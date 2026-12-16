Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21E7B606A331
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1Diw7C1
Received: by kanga.kvack.org (Postfix)
	id 2BBCB6B05B6; Wed, 16 Dec 2026 16:57:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26C376B05B7; Wed, 16 Dec 2026 16:57:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10C086B05B8; Wed, 16 Dec 2026 16:57:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 91E286B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:57:05 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 195F3160111
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:56 +0000 (UTC)
X-FDA: 85551206832.19.840419B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 5CFCD120005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l1Diw7C1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458214;
	b=ghv5X5XOu1ZuWjFC/n2hUCkejdxB1SJHKek56JgFngX8uIEsKWhytFwFzn0gQA4OHU9a4t
	slhX0pU6BmRr0UhmnmfFe+56SZ75omUvR8H5Nxjy9p+HnSBUQko642buC7PFAKrEjq1D0O
	bNuYzGRB4hclvu+EZvG9iCdhfBWGlOI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458214;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1hK0UiyIEkEjUOMiFxNtTF0h45muBVCFQNUuwSIoux0=;
	b=Cwcyj2cTo2IV3XODM5gG3dRgLziQ3kmVf9PVM1qpmko8s+To5F/kc7jNvHCwJUXpTzJQW4
	smYyTFzWAMxoE+0WceHlW+Gp3inh684Av3mz0NGV55TRgVL/K8MtI+gRLROkJqawBclSb8
	hfk+fMpPJ/o9XJqF1qeDOXnHVV7fiUA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l1Diw7C1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA46141FBA;
	Wed, 16 Dec 2026 21:56:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C61B1F01562;
	Wed, 16 Dec 2026 21:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458213;
	bh=1hK0UiyIEkEjUOMiFxNtTF0h45muBVCFQNUuwSIoux0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l1Diw7C1fdqfI9dTzRb/Hj8ZDpZpm+feLyYuoUcj3tMFFscnoDUzkWC2QQvBw+qVX
	 ZfWk1ITKRrw/hX6CwmTS86yb/jH49BdG/lwQcvVp2tW6m7JStNx12johz2TqkW230A
	 PTN4583BTbe3Z1iHBfokdnZyvDgr1mirxAUZtBaXErNzRhabmYNgT/nJZ2hKSkWZMF
	 mbQ+jCzZfHCS9rIPsdKrRA4IRNZrgaSHlcHVG5HBCnTaQ/muZ9k6ryVCsZX6L2qH7h
	 1VMaiZScRTNZ5y+QXvorAF0+/LC08BHRbzfhMYINdFm70qVcFtVm0g8wGOg/Z6q+ss
	 67muie8XTk0LA==
Message-ID: <sashiko-outbox-274052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/20] PCI: Save PCI-X state in the saved config
 store
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Matlack" <dmatlack@google.com>, amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, linux-pci@vger.kernel.org, linux-scsi@vger.kernel.org
Cc: "Alexander Graf" <graf@amazon.com>, "Alex Deucher" <alexander.deucher@amd.com>, "Alex
 Williamson" <alex@shazbot.org>, "Bjorn Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "David
 Airlie" <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josh
 Hilke" <jrhilke@google.com>, "Kenneth Feng" <kenneth.feng@amd.com>, "Lukas
 Wunner" <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, =?utf-8?b?T2xpdmVyIE8nSGFsbG9yYW4=?= <oohall@gmail.com>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Samiullah
 Khawaja" <skhawaja@google.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Simona
 Vetter" <simona@ffwll.ch>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Vipin
 Sharma" <vipinsh@google.com>
In-Reply-To: <20261215215406.985352-9-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-9-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:51 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: aut7tr8px6en4h6nno8uhojr98k45j6r
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5CFCD120005
X-HE-Tag: 1797458214-384695
X-HE-Meta: U2FsdGVkX1+IvlWpeEhf3BO2vIZkgpbKx5HHY4iLwmpwyfLtMh0XaT/SRblDnIWnQRsOggwhNQUAOtKh7yVuxPRDKG4l7IUVBGkJyBnwtFncnphtebONhp+hl6zrvnhkMY9ZckJBVnyqDTFO8zuVrNKxtaB2mGWa9wfZpWyRIeQBuseLVM6cL9aL9M/TB6ZTU8qxQ4R1zkO75h65eivUQhAtnIKdHXU6KfXlZNpCJTBvQ6+5faVrhd4a8w19k5LihJAmi0ZErFc7Is3EowyzolhrvV6JOWVQbPS17UhmJlvd9TQo56b9gqwMCeUQ65Xw6OrsqdL7FesoCcnnOO706yVde0apw+hiJyfk5q3x1mG7NWGKbQkHlIs1MxxmoStCmZzwQoUlyHQHll7TDDnuSaspsMsvhTf9OMNry8d0e1vGIe5w7f3+owEyvlYDrliWdC3I19DsdnOHrhHsG+kZ7N5rpOLDUA8/OKsm/iFDkL/rgSLRoUmE5vW+VQWf/foi2Jcp+kpRnNi6J05++ZpylIvlsMzxov8FV6i3XZc4iSP2PeY5viV/RwrMn81mHVmG5Rv+przcAOM0Ao8Ma76Jodhw4zXOqbA2UtQFXWSgUqJC4SY8jDjqqclIPgsP6qOZsiL6ZPLvN6tvHtY5YHKL4uWj58YwMFD4SeUm/1xtm1e7o+e7C+ugXVIUQLRhTHGtm9rCbc0IANQ1asaG5GYN31LO492P0betMAKJbmUXl12aaW/Sy2nNDXlmNE4fIA7HZks2t3bTwZA0+RKfSnLRrNnOSVnmaDcLO786ebU38zT8SMYoe4E3BrZIcu6qIdoSJx9o5dOus1CXSlpoEPYQVcNE4PYypzNzlICseMoJsbrAnmFXnvJeZtNDxDRY6VrrD15kk5F/sBF7mxLGZi1L6LRP4pw01sTJSZw736mVd4kJnYMCdpClQ+f3Hk7QRKov+N2ZwlsgavHJJeyZaic
 aXe1/9pV
 lg5FFA8hdWZEDCV/lnmYZgwp+MGTPcuzsjFe0UxMzaaOAzujqpDe7znfi2THd7ypvcxl8tIysBs5mAW3nEMVmH8OuyArIZtkBx1ixA3bX3bcXJYmXFlwo4f/v2QlqV23pF79Vh+HQ68EUUtt5wcS0IJzqYjia+bj0jCdDzqovNHPli2MYOpmiWPLtHkOUCcKtZhMyuhVh0+4gtpMX97byhCOUBPtLWRiW0WPNJlSV3vqNvaoMOa3etcZndaqfJFSmH+aPZgmmC/Az2XzGJK60agZvucQUiRy73jz4dclSQPs90R3GWWV+aWcLOV4letWmr6pTIs2ZFLKtE52ie4NRauPwermeQVvQiKyThawklpEi5XFxPSsg2D/j9dOmMm4VobtzvykjNZYDcTCKMrUhsGR2JdgvHVgpdG6IFxrEejmU3KYrZLOcvn0+wXM3tIPcqRKkZXHDvHZBVdS2pwa3aKhSgpUhIC9G0baT/FHrPMdKLzusjCsEUf3WOkvDIhngbIJGdMwFw8OZhndPqd0Ypa4Bn1O5h/GJYHvA7TBUSSpfoqpyPKK06FaWMELbpB8m0MUIZF+I7dIGLTZXlO0C4ae+mjYhYQQf4C22NjwbxHQebpQKSkBdEgqJuMj5LYes5KikOXtrT3bsYzZ5IMkQEsCvYqu2Y+W3OJiUVRfZNxDHBodzpSkL7WvVk7VQuwx7TH65u+MkDrou4Vq1kLaMgM/09ic13xFi+74n6kfzHRkszahu+vsO9YDcpxsiOuZffc8WHZ1s7W7unHQlt103wLfrDA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pci: PCI-X save/restore re-queries unreserved capability
  offset
--

commit 6a1ba3d9dda2d0ff6e87af77d0c0796fc6de5d3a
Author: David Matlack <dmatlack@google.com>

PCI: Save PCI-X state in the saved config store

This commit converts PCI-X Command register save/restore to use the
per-device saved config store instead of a private pci_cap_saved_state
buffer.

> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 1b4028de81c10..c8884ce2d2f61 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -1945,40 +1945,37 @@ static void pcie_update_saved_devctl(struct pci_d=
ev *dev, u16 clear, u16 set)
>  	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
>  }
> =20
> -static int pci_save_pcix_state(struct pci_dev *dev)
> +static void pci_save_pcix_state(struct pci_dev *dev)
>  {
>  	int pos;
> -	struct pci_cap_saved_state *save_state;
> =20
>  	pos =3D pci_find_capability(dev, PCI_CAP_ID_PCIX);
>  	if (!pos)
> -		return 0;
> +		return;
> =20
> -	save_state =3D pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
> -	if (!save_state) {
> -		pci_err(dev, "buffer not found in %s\n", __func__);
> -		return -ENOMEM;
> -	}
> +	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
> +}
> =20
> -	pci_read_config_word(dev, pos + PCI_X_CMD,
> -			     (u16 *)save_state->cap.data);
> +static void pci_reserve_pcix_state(struct pci_dev *dev)
> +{
> +	int pos;
> =20
> -	return 0;
> +	pos =3D pci_find_capability(dev, PCI_CAP_ID_PCIX);
> +	if (!pos)
> +		return;
> +
> +	pci_saved_config_reserve(dev, pos + PCI_X_CMD, sizeof(u16));
>  }
> =20
>  static void pci_restore_pcix_state(struct pci_dev *dev)
>  {
> -	int i =3D 0, pos;
> -	struct pci_cap_saved_state *save_state;
> -	u16 *cap;
> +	int pos;
> =20
> -	save_state =3D pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
>  	pos =3D pci_find_capability(dev, PCI_CAP_ID_PCIX);
> -	if (!save_state || !pos)
> +	if (!pos)
>  		return;
> -	cap =3D (u16 *)&save_state->cap.data[0];
> =20
> -	pci_write_config_word(dev, pos + PCI_X_CMD, cap[i++]);
> +	pci_saved_config_restore_word(dev, pos + PCI_X_CMD);
>  }

[Severity: Medium]
Can re-querying PCI_CAP_ID_PCIX in pci_save_pcix_state() and
pci_restore_pcix_state() pass an unreserved offset to
pci_saved_config_lookup()?

If a device's PCI-X capability was absent at probe time and later appears
or moves (for example on an FPGA device assigned via vfio-pci),
pci_reserve_pcix_state() never reserved that offset and
pci_saved_config_lookup() hits WARN_ONCE(!cfg->incomplete, ...).

If the new offset lands in a dword reserved for another capability,
pci_saved_config_restore_word() instead writes that capability's saved
data into PCI_X_CMD.

Commit "PCI: Save reserved capability registers in a single pass" later
removes pci_save_pcix_state(), but pci_restore_pcix_state() still
re-queries live config space.  Caching the probe-time offset or checking
pci_saved_config_reserved(dev, pos + PCI_X_CMD) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D8

