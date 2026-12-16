Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5DBB606A333
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbQJo0O+
Received: by kanga.kvack.org (Postfix)
	id 3309D6B05B3; Wed, 16 Dec 2026 16:57:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BA016B05B4; Wed, 16 Dec 2026 16:57:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A8496B05B5; Wed, 16 Dec 2026 16:57:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DC95A6B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:56:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6B922120122
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:59 +0000 (UTC)
X-FDA: 85551206958.21.7F573C8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id AB49F40016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:57 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YbQJo0O+;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458217;
	b=oqfOOXiAd/ODug5NqjOUA252c31Nn8Uzks2OlGt6Xq3YOULoK5N9/unYxsbfpNty0AqjaB
	qAojn5lFwxESpuEiz+MEQx+nX/Ww4nkVaCVDbpZc9VtPm1MPLUReKG2nUtILvJvvOMWAMS
	QnSU3ALU0PYUVX70It003TbEreadQBg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458217;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TUAoKBq3wZlODDP0SkC7G1+iaQgZWPLXIJZ7d+kFN7I=;
	b=7YEHA1ASj9Pvs3lOWL8FuNbRb3XpnsenqRqePNRaOpmK8s7cSA74wKyiOjqezuofEF88v5
	o8spVJQSxjNktNV94V+P4cXXGx7egNLxCvUMn3y97UX92D1SYTVjnKI9sdabULGwvbPpi8
	ramS63npHcDlzs/Qqfu0W4jiQbqviaA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YbQJo0O+;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0391946B3A;
	Wed, 16 Dec 2026 21:56:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30D81F00936;
	Wed, 16 Dec 2026 21:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458216;
	bh=TUAoKBq3wZlODDP0SkC7G1+iaQgZWPLXIJZ7d+kFN7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YbQJo0O+lyD/1p1+IORhdkc0bx/e0oUzlDbJQIrdMHwHp79r31N23shs5+lSGURob
	 pzG4VtkwSZUL7ToZf+eMNIJ2bwVh/3vRIpscy9NQAIWstEfDjUmC/eK2HX1RGcOnCG
	 b7rkxgV3mUOXEMjt4StyHLk//Fde6TQma6IOcd17H1suBbiImnnfaxUdOyHrG+sTiR
	 N7fn4L60WLmmk6S+aXMB7AC2mKxJEVX02z6aTbJto3TGQUCqyWfl8z894Jz94lEktd
	 2nP9qv2hSH06rBiUpDhygPE1X4sMqMaGcWoea4HRu99W304kBFkte6erxI+vKrISQD
	 NQpCBDfq3Eksg==
Message-ID: <sashiko-outbox-274054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/20] PCI/ASPM: Save L1SS state in the saved config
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
In-Reply-To: <20261215215406.985352-11-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-11-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:55 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AB49F40016
X-Rspam-User:
X-Stat-Signature: sctekxsgjh3cips31jii1pnwcther4rc
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797458217-782116
X-HE-Meta: U2FsdGVkX18h2lm30MEpHFW+NYZdoNnbiYaH53Zw2OlCKRzkuunumctNP1IanyBDzUR4DpryMMnrijuxWLKeOsC+JJpgEWZX1O+ZuRRcCuOMoCJYSowmSwbNTmOk8b3cjEgoEK1HRV+59uoeu4g9uKJca0Orz+AcQhC+WbjZ0cHki4QRRe9JWj7apq7MBemXYGu81rO5uXJGKzVbiEROtEtjA1N8rbgPD++Q6XW+FaCRFvXDt0N6jykY5t8Pld3WluJ4d8FWHUjZHfiMlYIgqhciHxcAN9vk3dfSP2Xe592kZAIEONOIv9vwVksTekJBKL5f9NXBqpDmdp9brfVjguInTtRjuUFk+06um23fYYgK3jpAtfKR3FbxqxlIIOKF1wZCXpPXrR29YFfvn/fhdPWTOKWMnBWg68JmWrk/h88r5fsO9su05AhYF2RokOz0M7wkk/iiyYoarAFCOrbOMF3W/1ewudvTErk59csURp9EhuW1blFjjT/z5RX++y7vHn05dojIHufprE619xyfqLnWVtLicrF22TBL+fr97UzcTcRD2eEzBDNZQWLfCBJnzfD7h+AjIdu81Whkwbc5927TVbParZ/9GUzVQZe02fxwiyzXxW84hbYXzFql21d0QVEedd2GUtLbZX+n2+NOJP8GYiNfMUZ543RBa1MhwavA1qN09/oZ8BNunYMEVPzM8CqQEV3oDRq3JJ0pQF84UtsiMr8Nv67Nuqm94zr0fA60uK07NCZlRXwry6WIBrXig40C9AI756qwyr+1lAAFRM0F2zC6FXunaAFnpfe4k7Ac8WlO8cogwusM0EdEKHyr0ospCnpwYsc5dYyXTiIZjzqArfNivXv1eJMcaevVt6fvPGSJTZWYs3W/ppRliHIn9dR5/MAhfu8jqvulYKrSPxgs1+bHymet70VYDINVwHOnGXtJwiTbM9HL4P2Xiu8/YO89SLBAjJd6Ky/gSLt
 MgDhtcYU
 btB/x/wO8jeznAjiywwi9CGlxTM3WWwAccKpe3k+E5/BvV3iNb3YSLF1ECYnDbWvKU3Pgoe3jwafgSQe2MRtGlSE8pDGJ5Wqs80BfWqanlJ5xTdFuMIf1CS6+2G7A+8a/J2hIlSMiiftbkDJhJsk8SGJ/Qtg8ePJ8IfSUToIK8lr3fi29A3iBNJSGW7yaAcMSk8Drl7Y6bLPbpdNuygFrGEnj5QZAMaFPbzWU+g2a0zvZAob4mv8HwVnQreNZ+F1ZxJACs23V3JPG1YIHKYDS93hWlJWZaX3qNP9y2JYVqto07Blsz0m4bsJTLcMkYbDwY75N/MYpgrvTP2abXZSshSPYAWbTWTQzWoDPZi5/WkBT6uF0SjqaKEBYEHeZtIzbkedsjLJtBz6tXVjVRz5TFs13tpSgNWiQFwxxT4P16n1DiKJADuTssvLf/zpe25NS+dleJJTgcvC/4DoO0x93rG+CJzj4NZFqHvbDKcKxhMeZupoiT/iEN6aJUVeVr9cY5Hty/RTT68SRfhXsHRCT99E1hZ5BUn+cVBrouvZRe+AUuIbolkhtGSJuAiJPzd//ElXttI4ypd/iT6F+yGYOS/VSzWjgxrvt9Kn5NvOuzU2MdNR1/ooNIZuf6Equjhr/ceXBW6vRSnDzINysi0Em657OAmb2jojAd7E6GZhcKSX0LW9+ulAOpGDACaaN1daNDdLilQnN1uL6XhLTLcb5R7My7PdOYKIVdCNJjxBcd17H2Zpw04N0xvJNr1+VEVpc0BKlxtZBYKxMb2ERl2Tbbsc4Xg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/ASPM: pci_restore_aspm_l1ss_state() fails to check CTL2
  reservation
--

commit a87efd30acffec6aa993d9284eab4fe2787b64d8
Author: David Matlack <dmatlack@google.com>

PCI/ASPM: Save L1SS state in the saved config store

This commit converts ASPM L1 PM Substates save and restore from a private
pci_cap_saved_state buffer to the per-device saved config store, reserving
PCI_L1SS_CTL1 and PCI_L1SS_CTL2 in pci_allocate_cap_save_buffers().

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index 02185642b1fc7..db59a537eb8bb 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c

[ ... ]

> @@ -139,17 +132,17 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *pd=
ev)
>  	if (!pdev->l1ss || !parent->l1ss)
>  		return;
> =20
> -	cl_save_state =3D pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
> -	pl_save_state =3D pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
> -	if (!cl_save_state || !pl_save_state)
> +	/* CTL1 and CTL2 are reserved together */
> +	if (!pci_saved_config_reserved(pdev, pdev->l1ss + PCI_L1SS_CTL1) ||
> +	    !pci_saved_config_reserved(parent, parent->l1ss + PCI_L1SS_CTL1))
>  		return;
> =20
> -	cap =3D &cl_save_state->cap.data[0];
> -	cl_ctl2 =3D *cap++;
> -	cl_ctl1 =3D *cap;
> -	cap =3D &pl_save_state->cap.data[0];
> -	pl_ctl2 =3D *cap++;
> -	pl_ctl1 =3D *cap;
> +	cl_ctl1 =3D pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1=
);
> +	cl_ctl2 =3D pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2=
);
> +	pl_ctl1 =3D pci_saved_config_get_dword(parent,
> +					     parent->l1ss + PCI_L1SS_CTL1);
> +	pl_ctl2 =3D pci_saved_config_get_dword(parent,
> +					     parent->l1ss + PCI_L1SS_CTL2);

[Severity: Low]
Can this guard pass even when pci_reserve_aspm_l1ss_state() failed to
reserve PCI_L1SS_CTL2?

Because dword_map is shared across capabilities, a malformed device with
L1SS at dev->cfg_size - 0x0c and an overlapping capability (such as LTR)
at PCI_L1SS_CTL1 leaves the CTL1 bit set even after
pci_saved_config_reserve() rejects the 8-byte L1SS range past cfg_size.

pci_restore_aspm_l1ss_state() then reads 0 for the unreserved CTL2 and
writes 0 past dev->cfg_size (wrapping to offset 0 via PCIE_ECAM_REG_MASK
on generic ECAM), while modifying the overlapping register.  Checking
pci_saved_config_reserved() for both CTL1 and CTL2 avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D10

