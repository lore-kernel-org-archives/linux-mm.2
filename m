Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1F8D606A33C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnwDgd4C
Received: by kanga.kvack.org (Postfix)
	id 5C8106B05B2; Wed, 16 Dec 2026 16:57:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 578916B05B4; Wed, 16 Dec 2026 16:57:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41FB56B05B6; Wed, 16 Dec 2026 16:57:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 99B0E6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:56:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D0F1A1C0846
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:57 +0000 (UTC)
X-FDA: 85551206874.12.1E5F059
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1256080002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:56:55 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hnwDgd4C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458216;
	b=h2wUqGw/Gd7yxd7PEEepz4l+RZkRoaD2BlPYbTO9NrkfKmdh6ctxeqD93O38s/fdKlPn//
	OD5Va2p3dKqOEpWltGlRZA/Q3ur4W2ZnFbIpzQ9vI7wubF/Sd3WIPRBQC7MdEAMh4FyPSu
	pxVjfVzs2bqSS7/+LL3m4qXe1fuqOC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458216;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lSv2kNvuCn/CmOHdytvLYkzkVAP7lsfJOcONt5cl5ek=;
	b=N3RvofaMtR8PrgBaN5WTL75B6EWJsh5HW5FW3lREKcEGDZuIuamlSEIXHaV05nUofWCvmV
	iw6BeBtdTQq84trBi3Lze4ajxhsgzNUCd1rLREfixvW8QpIms5HAcgPGbup7YVTqCdnw63
	ebvc+cYi0NqGUzQN+5DgRSWWYZdG4LY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hnwDgd4C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5EF0D44890;
	Wed, 16 Dec 2026 21:56:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135E61F00936;
	Wed, 16 Dec 2026 21:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458215;
	bh=lSv2kNvuCn/CmOHdytvLYkzkVAP7lsfJOcONt5cl5ek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hnwDgd4CM/40j8X+WrrNY4xxsZ120+iOOjrPo4wx9bQF/OZzm0Ysr0BECQONw9TdO
	 KDGjuPh3CdwnZ2J5acWV8GAiK5L5nb+Tv97qTzdVMkxef3rnoRIKpuINGcrubk7rws
	 21G59qJWjeGAldJXo/n5fCzA6JhK1jBYmI2PgVS9MgK4z12NixDQlb8R/iBvcntAmk
	 dj3c4TfFqzvyT+gWAkXJMqpVFqHOWNvDBlpU7dhTtpiPHfmflrecYRMKbMYkOj2PNA
	 p1CVAPwGZtZXkhEcuqr/N1JSMv7Irv+nfSF78cmnvGdlsg8aLnIg3Ntqcgjw0aEzEg
	 qm2OP5GWnFW8w==
Message-ID: <sashiko-outbox-274053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/20] PCI/ASPM: Save LTR state in the saved config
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
In-Reply-To: <20261215215406.985352-10-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-10-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:53 +0000
X-Stat-Signature: ykz8gt86gijcay1gy8mwoztk9jbs6min
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1256080002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797458215-738723
X-HE-Meta: U2FsdGVkX1+njA9216a2SW25Mc1wGwgV2ocEOvtANMVCnQg9lBsB6+NrhbE+x6dCdJuYEYbMYEtdcT/c9bJ5WPrwRLcbjRAS2I2xlKrEqng5RqmFVM774gL0eYsD0BMLEoPEns01gZwFFPyrN38pFiLYtuCAI3Is+JNlQOCpafW/XgLYJhs81uzjk+gUAAvy/hH2MZwwf9deY2zAr3u6okpxONPWA3+EXYAc3HtjkzFCwepKKEDzbJw8ZHJiMt5uFmmrCGek3hD+as7l7Q8ZykvaT8P7rJQUkokprL7avSnDDSY7q9oTY/z4JgVnK49edpJRiq+qVXGyxqZtcfQUs1Z1jo5p9rG8qjklW0Qy0EJ8xvUxSCUIeKao8q0a1PuDK9GhqK2bGrhmr1+ompd+qqH59RoHgVVDjSv9n6ysMdlo0CAkr+94QcUkpjFVNg1xtsJtHYEXM/hcTpkiI1uOHfI40XSbcW0PlUNKN8Ke5NCZYuwNMPGIrs72nsBfRee+HLrv5BlleeNVmF4jb2U2rC4R8IB5IWjr8CoB2JhWBrpoChZhVChMCqPUa99Tnug4/0STmJJY4nYpMpC2XPFHOyHGAi/KC0jNjWiXH9iYtKF1P95caGoCL/IUgvACphJ3OZmeYe+tcyfDKFTwuAb3vG4DPoMSxu7mihcwJlk/28vaduBUAqVeg33hitEKhjqkfgbjasQHI0+U5pPJ0pdk1cel+YWdJfNNenCRN1JlC9xYT6QFQDqVTwfdO5Te5d5YtRUyJxRsNlQPPaZxslZDiBn+nAKuZblaw4bQj13sSA8DTOOl10PRQax5Tcu6vZSNSjERNu5OWZ2EDuULWO2s3U0jJVMyqVXj27t/5NOpBExxax49a6Inkx1v9ckav5V16FOHWCkojBfpAU1QosROKXY8mw4lawQHKsWbBnJpKOhCJVNIJpaZu7/n2YU2XKCO9Rccz4kkDkBreW9jhwe
 LtnXTK7O
 No4BcZMo56MxdTqbkiaCwAJAmjoi2C4t+pntgcmcLksPd05AmspcI04c+FqRqsEH2jGtOMAqSyF7Y/viPJ0rH/5/bdRv+euJscnghfiqp9noCOhE04rlNU536HCmtTaaIgQjSYpPJ11VnY4DXRJW9mAZRuot80B6Xqwml8kwthKUmzSLSsv+DgM3V5TRGr0Jdyf+YVk9aQnBEaMtrLKQMH3rjIPuswkp6O1083hpsBNBsvJSW7zZOoRAOzqbxXSWSes/F211ui9BkJVILeoMfn4eAPJ2phvp8IJ1WMjAR7kgIBeHf/0rbcHdg9C/XFpABA4PG0t0VAcwCmjfPHN4RU+TdnBSqtWtcyfacxNNMUlRGTkH/T27pibHr3rIhv0qjO24WN1J3raxxTfsfmOXwowIwxg++3KUln64j7qqNWqt0kuExIauSP+wNpjOXOqScnb75koyVJXiArCB2vIRnSI4Gn49UOWSHE+EXWOluhMwL9gPxD20eOaJGCKPdisZnlc/1PtwyYGvgdqL7ZMjX7dCITuyGnQPpPNteuZ0TohqSHx0V9Fd98AU4jH3eXddyCbCrXRshkvbindvsuHbQWb+PNeuuXP/C+e3UJrpTiNlIF/eEi6sZ06CYaHfID9cmBgUOEs5pepDWSQtfW/JufX87WvFJu3CmzO3o5K0R/aiTPjWXNaEPCgHz+DDsSugZXczGAFMtdfp99gnvemA9osH/4V6b0aziu3l0eDmIg6910vnWLq+Vrn0eY/G9uYAa4uJXwSahbmv/tl49ZjuGW9dUGw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI/ASPM: unguarded device-supplied LTR offset in
  pci_restore_ltr_state() can WARN
--

commit c1868b9b9c98fa6ed372828c4c0bb019a207d4be
Author: David Matlack <dmatlack@google.com>

PCI/ASPM: Save LTR state in the saved config store

This commit migrates LTR capability state saving and restoring from a priva=
te
pci_cap_saved_state buffer to the per-device saved config store, reserving =
the
latency registers by config space offset during device setup.

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index ba096fb4d5a63..02185642b1fc7 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c

[ ... ]

> @@ -40,31 +38,31 @@ void pci_save_ltr_state(struct pci_dev *dev)
>  	if (!ltr)
>  		return;
> =20
> -	save_state =3D pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
> -	if (!save_state) {
> -		pci_err(dev, "no suspend buffer for LTR; ASPM issues possible after re=
sume\n");
> +	/* Some broken devices only support dword access to LTR */
> +	pci_saved_config_save_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
> +}
> +
> +void pci_reserve_ltr_state(struct pci_dev *dev)
> +{
> +	int ltr;
> +
> +	ltr =3D pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
> +	if (!ltr)
>  		return;
> -	}
> =20
> -	/* Some broken devices only support dword access to LTR */
> -	cap =3D &save_state->cap.data[0];
> -	pci_read_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, cap);
> +	pci_saved_config_reserve(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, sizeof(u32));
>  }
> =20
>  void pci_restore_ltr_state(struct pci_dev *dev)
>  {
> -	struct pci_cap_saved_state *save_state;
>  	int ltr;
> -	u32 *cap;
> =20
> -	save_state =3D pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
>  	ltr =3D pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
> -	if (!save_state || !ltr)
> +	if (!ltr)
>  		return;
> =20
>  	/* Some broken devices only support dword access to LTR */
> -	cap =3D &save_state->cap.data[0];
> -	pci_write_config_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT, *cap);
> +	pci_saved_config_restore_dword(dev, ltr + PCI_LTR_MAX_SNOOP_LAT);
>  }

[Severity: Low]
Can passing a freshly read LTR capability offset to
pci_saved_config_save_dword() or pci_saved_config_restore_dword() trigger a
WARN_ONCE()?

If PCI_EXT_CAP_ID_LTR was absent at probe time (for example, before a
firmware reload exposes it), pci_saved_config_lookup() sees an unreserved
offset with cfg->incomplete false and emits a WARN_ONCE() splat, whereas
pci_restore_ltr_state() previously returned silently.

Caching the probe-time LTR offset or checking pci_saved_config_reserved()
avoids the warning.  Commit "PCI: Save reserved capability registers in a
single pass" later in this series removes the pci_save_ltr_state() call
site, while pci_restore_ltr_state() remains unguarded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D9

