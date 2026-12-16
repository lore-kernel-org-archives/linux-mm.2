Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03555606A334
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmtSPnme
Received: by kanga.kvack.org (Postfix)
	id E82156B05B5; Wed, 16 Dec 2026 16:57:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2B9A6B05B6; Wed, 16 Dec 2026 16:57:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA5476B05B7; Wed, 16 Dec 2026 16:57:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8ACB06B05B5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:57:04 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1DC57A1248
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:57:04 +0000 (UTC)
X-FDA: 85551207168.21.243D3C3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 5F35318000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:57:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nmtSPnme;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458222;
	b=Durd1WbNwPk4B3/ryMhh8Kbc3JRb8TdGDKCCIVpTy85QK+7KqFeNAqvaOZsyxN9t0gJVBZ
	EFMEZaBsRtsr0Xyq8N1ajwItDw+BGz/FLaWkrszEwpRM4rPqa5HkqGbbzXDCo4BvZFgTyv
	kElIbrROFePy+nk6Xw9qoSOyjjVwpLA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458222;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LHYJzFVZp/QDrsf7ViiKSO1z6Q2TPmfMlwZL+o+Q5Ag=;
	b=0HK9rZcMDQtZicP/IY8ra1gx7mgHw4Au2zNZzxig0WKXZNOmfYtwpNvbgXqEiONlSKJHu/
	azIXuFCFuKDxGk829tPfC6UFDnDGe26rn+TOCk+rVa6ylKuyFAHDHutIpJOoaYFln4dlUi
	RK+OlDnF7smraDOtwQBbp/vBdBazFB0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nmtSPnme;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3AFD4466C;
	Wed, 16 Dec 2026 21:57:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE171F0156B;
	Wed, 16 Dec 2026 21:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458221;
	bh=LHYJzFVZp/QDrsf7ViiKSO1z6Q2TPmfMlwZL+o+Q5Ag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nmtSPnmeOXkRRiynUJNKik5bJ5oZ/9gCaxN56aeZDJP4vtLK5/FD5FjhRCLtWcCHV
	 92RdQNtEaIXCgBMvNRGPxCmu5MI5vLnhD0Fk07xAfnqppoDLt/eQWcJUGSx+v0nVpl
	 aBP9IKHWSkrMgrGp5UiPUwcXZs3+dShvwymxpoJjPpEnLuIYdvpZnLTyM4CYQSvzYA
	 9HO0Ios2VNkp0VUhlVaLP9i4LFo2ymuaQKZAAARH38+2pdjnaE8T0i5LxdiTBcdbYR
	 EN3Xz6J1T7DvZSnVLqAKxKPyAkl4SlHX1FMHLdISqR1u4TmqsD6NlqXVMcXtuODPjR
	 P9i3jnjiWwzLQ==
Message-ID: <sashiko-outbox-274061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/20] PCI/VC: Save VC state in the saved config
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
In-Reply-To: <20261215215406.985352-18-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-18-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:57:00 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qr9y7oy7qx7g8potsdbi3qku69yiyaip
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5F35318000F
X-HE-Tag: 1797458222-989213
X-HE-Meta: U2FsdGVkX1+Betl37+MSIW9oQJfecAXKCMcI0hMXoqGR/6etCFLpmBRgKHhVSvlQpMos9clrnHLL9AXjfT214BM+BJxNVDadBfAGzCP54CemzF+vTE3XVRcsz7kdZ7NqGmT/nCAoKMRdMpad9fRCDQenZE23zOORWEGQ3INs7LPrXkgPxWqB0aZxBRGfI8d7PErwVoopTDhfhI/hH2VFuhesQVoS+t8rpKHnjRJLSRDIlwMijmTTwx9A5+BE7AfSsEzQEv+8YPGyLuy+FjPpmP6WudMYpW5MmJYQn2UncA/wKYwZSSTvEU5Njf9+tfFquhGUl3UdzwaNGxo5JxYSs/2mcLLDaKcvcTvDeC9Wz0fG4mGyttbhHtAlO5PzBo9GzBDYIn4WGbnXIjdXIT1pMRi3iE22kpdIbWWSNrUpOZLl0vlbqta6t0RFj2h39aqb4Y2KxKuax6og/RTldfujrG6cAK03gmBXEyJgI2ZtIfQ7aTmRBr8IWCBqSURjRDSVLMJqbHHt6SGrS7AFNqSrtN+aqHqJHe1w+yVIYnR49+Xm4Y0hkcgxx1kN9BfO/DnJq3Oy01/1updKXB8Lt4vnEV6bzy8Fe6PhUwjC6+Ow1sjm5DdIzXna0WpjYzLOLrF/c9O2D5/31XsS3YWhWTYsNogXMjY0ok1q31w+pxZJ2vp3m4Nr0ZGC9OuBjl3/nvHFFPpS68z+mCd8sJTBT2Qg7/5CJ4C3BYfL3FossfDD0nCiHxgoNkXEMAHiGKofyZBNyruNw9SKX0KKzP3n1M7qUnYP60hnj+a81RkwleZf1KgZAwNcoZEcJepPxLUrfOBnDrNubq1rkTFUM1gCu4tMGQ+A7kEuH1zSLxwTIIKXDNgB3gyzCCscab4nrHk5ATSLwZSlIK1jdizz7gIWDK4jhdSjwh4FWhjrZXislRH/PAnHOZqmDDGkpZU8Zhu79pV6jOTx1RTFlQ0F1TckYkS
 bZtNq19a
 ww8jRSWc6Gix5XBY5EqaL8UkjxiIwzJugKBh1PeMai4OH6pfXtR7oDKycxScqWwIfUPh3tPoPwpqjprtTBkOuyc1fef8w5/HocTDhN4a9dxZm3YS9cVPn0GyKpMANOPmAruCFhaunRDghthEX/t0mkF5wNWS9rQnfVvhXBKFj+x4c99R+zWFH930MQDpQYe8aU4QkH+W37TlPYRwnwsVOUlW8GDdVanjtJ1T9Rs66JnoolKpCT3NMaUCs6U8OEIIaM+B8Q0dJQOdYcfJy9W3QKACx+YsyMb7+yzV1/2V+Ow8nu5qDsUKmtabCKJ/2HqAfgomsr1cZmv4rAJfLpH3jFw8Gl58Gov/RgPR4T9imZulICIqwXnEL49hiGxASCYgBnWxFcnrYQJk3ZOfmx4BB0kj3uL7YiY+zOexgL+xcfU/axJxmI4fnRqnBeba3/1t3yUGTTQKbUY7QEGnKX1ggd78AKXXUf7UgMDD6Vg4lZwigb275anpK3XlCbMGjJK5kGcROJ5qzQ93WdowheV+Wmqn2W0qRioMXeptURWpskOUa+4dlyb/mgmq961pK22UIZYPuMw5+fH60DrZQO1Noxaa2yB3RWwIKeEaU3dlSeDiANpkUmN1h1mkymIbMnevIMnkQz3CW0Jp0ONr8Bbsn0qJtKCQy87JtSTj6k/N6ZEa49y0wyW70lvvyhpMGwyNQjlQ7EOpjpoz6PW4q84+/4XhyaPIt/ZGEqVh20pWE6l4hMB040fiCDl3IaP3kXuaMbSNKECuWAO1eB9Z2poRG+Fdh1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/VC: partial VC state on early return in
  pci_vc_do_saved_config()
- [Medium] PCI/VC: restore loop walks past VC cap via
  pci_vc_restore_res_ctrl()
--

commit 3c50edd3ac414657f04562f4043b506f4f8e3056
Author: David Matlack <dmatlack@google.com>

PCI/VC: Save VC state in the saved config store

This commit migrates Virtual Channel save/restore from a private
pci_cap_saved_state buffer to the per-device saved config store.  It
replaces pci_vc_do_save_buffer() with pci_vc_do_saved_config() and drops
the per-capability save buffer allocation and error reporting from
pci_save_vc_state().

> diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
> index 5b507207d56d1..2f671ac285f9f 100644
> --- a/drivers/pci/vc.c
> +++ b/drivers/pci/vc.c

[ ... ]

> @@ -200,34 +253,23 @@ static void pci_vc_restore_res_ctrl(struct pci_dev =
*dev, int pos, int res,
> -static int pci_vc_do_save_buffer(struct pci_dev *dev, int pos,
> -				 struct pci_cap_saved_state *save_state,
> -				 bool save)
> +static int pci_vc_do_saved_config(struct pci_dev *dev, int pos,
> +				  enum pci_vc_op op)
>  {
>  	u32 cap1;
>  	char evcc, lpevcc, parb_size;
> -	int i, len =3D 0;
> -	u8 *buf =3D save_state ? (u8 *)save_state->cap.data : NULL;
> -
> -	/* Sanity check buffer size for save/restore */
> -	if (buf && save_state->cap.size !=3D
> -	    pci_vc_do_save_buffer(dev, pos, NULL, save)) {
> -		pci_err(dev, "VC save buffer size does not match @0x%x\n", pos);
> -		return -ENOMEM;
> -	}
> +	int i, ret;

[ ... ]

> @@ -243,16 +285,9 @@ static int pci_vc_do_save_buffer(struct pci_dev *dev=
, int pos,
> +	ret =3D pci_vc_do_word(dev, pos + PCI_VC_PORT_CTRL, op);
> +	if (ret)
> +		return ret;

[ ... ]

> @@ -278,21 +313,20 @@ static int pci_vc_do_save_buffer(struct pci_dev *de=
v, int pos,
> +			if (size) {
> +				int off =3D pos + vcarb_offset;
> +
> +				ret =3D pci_vc_do_dwords(dev, off, size / 4, op);
> +				if (ret)
> +					return ret;

[Severity: Medium]
Can an early return from pci_vc_do_saved_config() leave VC state only
partially restored or reserved?

Previously, pci_vc_do_save_buffer() checked the total layout size up front
and aborted before touching any register if the device-reported layout
changed.  Now PCI_VC_PORT_CTRL (and on later iterations, earlier VCs) is
written before checking whether subsequent arbitration tables were reserved.
If a device reports a changed table offset or size on PCI_VC_RESTORE and
pci_vc_do_dwords() returns -ENOENT, returning early leaves PCI_VC_PORT_CTRL
written without reloading the VC arbitration table or restoring the
remaining VC Resource Control registers.

Similarly, if a table exceeds dev->cfg_size during PCI_VC_RESERVE and
pci_saved_config_reserve() returns -EINVAL, PCI_VC_PORT_CTRL remains
reserved in cfg->dword_map while the VC Resource Control registers are not,
guaranteeing a partial restore on later resets.

[ ... ]

> @@ -325,122 +359,96 @@ static int pci_vc_do_save_buffer(struct pci_dev *d=
ev, int pos,
>  		/* VC Resource Control Register */
> -		if (buf) {
> +		if (op =3D=3D PCI_VC_RESTORE) {
> +			pci_vc_restore_res_ctrl(dev, pos, i);
> +		} else {
>  			int ctrl_pos =3D pos + PCI_VC_RES_CTRL +
> -						(i * PCI_CAP_VC_PER_VC_SIZEOF);
> -			if (save)
> -				pci_read_config_dword(dev, ctrl_pos,
> -						      (u32 *)buf);
> -			else
> -				pci_vc_restore_res_ctrl(dev, pos, i,
> -							*(u32 *)buf);
> -			buf +=3D 4;
> +				       (i * PCI_CAP_VC_PER_VC_SIZEOF);
> +
> +			ret =3D pci_vc_do_dwords(dev, ctrl_pos, 1, op);
> +			if (ret)
> +				return ret;
>  		}

[Severity: Medium]
Can continuing the evcc loop after pci_vc_restore_res_ctrl() skips an
unreserved VC walk into an adjacent extended capability?

pci_vc_restore_res_ctrl() returns void when pci_saved_config_reserved() is
false, so the loop keeps advancing instead of stopping.  If evcc reads
larger on restore than during setup, later iterations step past the VC
capability where the shared saved_config.dword_map can match a DWORD
reserved by a neighboring capability such as LTR or L1SS (already restored
earlier in pci_restore_state()).  pci_vc_restore_res_ctrl() would then
overwrite that foreign register with a bit-31-masked value and could trigger
pci_vc_load_port_arb_table() or pci_vc_enable().

Having pci_vc_restore_res_ctrl() return -ENOENT when ctrl_pos is not
reserved and returning from pci_vc_do_saved_config() would stop the walk at
the first unreserved VC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D17

