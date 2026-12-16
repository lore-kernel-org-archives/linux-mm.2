Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E646C606A332
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEgodJ6k
Received: by kanga.kvack.org (Postfix)
	id 1F7F86B05B4; Wed, 16 Dec 2026 16:57:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A8086B05B5; Wed, 16 Dec 2026 16:57:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0700F6B05B6; Wed, 16 Dec 2026 16:57:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8F8096B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:57:03 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 11DAD400C8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:57:03 +0000 (UTC)
X-FDA: 85551207126.05.CD9B1BA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id CA47820005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:57:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OEgodJ6k;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458221;
	b=Zm//z0bhvEJ0hfiWQxO3gb0m1dhD7WQLLD/pPR1Z0SNxE/M/mjJfeg9q9GqCXUZzRFJo7w
	yjUGMVxG35lM/eQ3IFVDlOq985+1Fv3KB0p6ctqpVJOX9ynJWfYYSUxn4D4dU14SZACAl8
	08ycYTE8uD62PiSg0pw7HgO6KAu6ly8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458221;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MwI8c1E5NEY1ucO/N/P49FUsu8eo8SMdZVpRpW5tr2I=;
	b=N47kLcwtSlqbGrAo98IemVGTuZ8NvIw2xhnaacDEDw1sv5GGy+jv2vh+pSDIW2ShPzp0Qh
	h9cYaL1ILaib2moAmFby1vNFFA93he2mWLbtNuLGxoou3hYEInwvhLPj7Or0KTsYT+F8k/
	3pyLCjAuVVRMw9nh1BfmD6nl5mJYRR0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OEgodJ6k;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 17A3F448E6;
	Wed, 16 Dec 2026 21:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A50971F01565;
	Wed, 16 Dec 2026 21:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458220;
	bh=MwI8c1E5NEY1ucO/N/P49FUsu8eo8SMdZVpRpW5tr2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEgodJ6kjCFw03gbuqM2JoUdaMMcob2f5giSxxE1C6qUoOwHB9Zv/z4rltl6Syeg3
	 lb+vq//VovfpFLzrUkKHhhPhSCgN2eGKV3WiazAjoa4AuXOfFJtYY+4yUwtoXlS6ak
	 IosC/V49G+leYK0IegjU3o69r1VTQsQq3G3iNdv4nRnWWEFlRIJAyT3zVDGgrrGihd
	 0ks6eUSGrLMLX+A14lnAfoWTQQbIi80mSKYAAJuSOs5+j16SaDXRMn4NjoUIeuO0Ok
	 qORwUtc+FC1X6L8uehq2D59xRRjOONVtfLkb9+8jjcFvI24bRszRkcMxWk9PilMDBy
	 mx9WboFYZP8sA==
Message-ID: <sashiko-outbox-274057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/20] PCI/TPH: Save TPH state in the saved config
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
In-Reply-To: <20261215215406.985352-14-dmatlack@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-14-dmatlack@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 21:56:58 +0000
X-Stat-Signature: trzwz3o38xfk34bpexyc78dped7rsoqu
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CA47820005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797458220-532805
X-HE-Meta: U2FsdGVkX18Si/3NdV+wnSdigzp03S1fi1qNQzFyWkLShmReSfFbvDdoNhzjdxLoILKOlHCbLzwAzw0aTqmvD6bTKW0C7tdtMUzKLIucGVFygZHBgzouDpzh6sr8VleLKzT0gdio6jaiNYQIclaIJyaKmnKDocGTqFf0lBnpRI0nTJipvRzRqTYj0rLMb0484qAxVDSwT8Y3laE2NRTamxdNb149J3noGAH3oJ6dC3yPZdeFUYhR0A72wt2VE4LvywfGSOnzXJdHJBT6i0d5BmPmzxvs9ak/ZOikO+W46I670ipY8IgZkRSk8fboqP9fJzsceuaX8QZ/WQ4FA9nLrY8/XYAUVH36i3FB0nl9SNM7yOtnDfpv+nVIP65kjZwjHati/YPB2Sfz07aM+U6hLbmpcxHVgMWdPhqFPp3GM+QCzs46nBonyLXj+60CJVde//c8d4Dypz6r4YnvBjynp+shIJ46FJzu88Fu4xxQTTEUAUdBdQ24OZDI/N7xU0qAkt3fl8uds1c3ydY9doW4AapPpAzIxU5HKVaIxBKf0rRp0K88BM1Ad2H4FmrZ17HTVw4+/kc26I9zA3nXYIHMb1dWuhVddUYZfhda5uA86XVRHCfLDFieS8X+ikStm0egZEbf9czyVg1fK1GuLnxXkdWP3L8ZvvuZUxrFkDOm3WFtYB/50DJHjORxPfTzrDxUwtnrpLQUs2chUWejF+VM4inTk9lFGPafEqcMxuacmYUpvxsrSAWt3vk92zMvZAs/rhu+9sxutbt2H6RS1iRhpj79QQeaj6l/FdjSMV7wPFyMlnZLcGL2s/dqPYMEZhnj72RdtrunoaMUlNQWN/zjRTKmaUQ8LByCfqiKErc0VBHfOYq690uh0QWxu5NircF5FyOYckYuzxnDMqC/nup5iTiMHTKM/TytOInU8zP7VyVtw09qrBM4P0IlawgFSwgk0vVLWR7IQdeeThm8oeG
 PMwbX+Dx
 euezeqZSx+482cPdbUevgqVIm1czicKYb5r/AcPGArL6P3iuNzXGymsd5LVG9MlFd0RmyycJ/KWjAETqnFltSZCsHWuiW/LZeczW+yz1Yp8cIynL6Qmb8XYbcoH9XjeYQwe7gfE8iANy4h85tS1YRGz79WuFYhDq3TYn/9+KcRdAl+uitvutr9MEY+fYR3KY6rR6ZLVZnEni88hZ82Fmfk7wmDmIlXnx/0HxqHj+5cRnh1ax3d4S9krOVs2vrNRJQmhB8hlTNnY7+cJ85qP4ygEYnTJcyOxss60nbgqKIhpYm+BjnAxwtTwHXUt+MfdCpObdDO4BPpWu8ngIJDdIxVg6YLEkSMMv4NJCos/MYWduilLJY42DIT3SK5hnQDoq++cb3vR07TdsVC+9SL2t+Scq6YhX1CNssYmfZaUvkl+R+dhkBtnL4K/lx01gbayzWo3WaP5CLv9vnzyFdgAqQfC5WpTfx2ctxBB53TzDqBMz3g6oEh7E5BEjldrynrFuZXWutiFF6Bb+zhQ5XB38x9y63O9VP1A2Tjm2METQqiKCq8IR0Z49JkWCJi03GNaH2aJWnnZXqLEFfHPs1oULs53jsYf/L79Eg1iW+CQifl+I7exSAsQpcqRXFLrlPcquC+YLYPE+R+f817J7wJ196fL2mn7UevRq+r7MY1Gu9bT5Rg7QBTF/22cFoescngH6P7FCoDZHdK2c109Q6GsxEFBq4B9O/RYIYs2qNyOP/lwEtrCSZoG6R2/jITyHufx3dibvtZLVWJW7y4yKw2MeTghVA2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI/TPH: unguarded live ST table size in
  pci_restore_tph_state()
- [Low] PCI/TPH: partial reservation of PCI_TPH_CTRL without ST table
--

commit df6640898a1d7fdb102ec4bedd75bba2bddc6818
Author: David Matlack <dmatlack@google.com>

PCI/TPH: Save TPH state in the saved config store

This commit converts TPH state save and restore to use the per-device
saved config store instead of a private pci_cap_saved_state buffer.

> diff --git a/drivers/pci/tph.c b/drivers/pci/tph.c
> index 4d064b86befcc..12b513b3a353a 100644
> --- a/drivers/pci/tph.c
> +++ b/drivers/pci/tph.c

[ ... ]

> @@ -452,29 +449,19 @@ void pci_restore_tph_state(struct pci_dev *pdev)
>  	if (!pdev->tph_enabled)
>  		return;
> =20
> -	save_state =3D pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_TPH);
> -	if (!save_state)
> -		return;
> -
>  	/* Restore control register and all ST entries */
> -	cap =3D &save_state->cap.data[0];
> -	pci_write_config_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL, *cap++);
> -	st_entry =3D (u16 *)cap;
> +	pci_saved_config_restore_dword(pdev, pdev->tph_cap + PCI_TPH_CTRL);
>  	offset =3D PCI_TPH_BASE_SIZEOF;
>  	num_entries =3D pcie_tph_get_st_table_size(pdev);
>  	for (i =3D 0; i < num_entries; i++) {
> -		pci_write_config_word(pdev, pdev->tph_cap + offset,
> -				      *st_entry++);
> +		pci_saved_config_restore_word(pdev, pdev->tph_cap + offset);
>  		offset +=3D sizeof(u16);
>  	}
>  }

[Severity: Medium]
Can pci_restore_tph_state() walk past the reserved ST table if
pcie_tph_get_st_table_size() returns a larger count than was reserved at
init time?

pcie_tph_get_st_table_size() reads PCI_TPH_CAP twice, first in
pcie_tph_get_st_table_loc() and again for the table size.  If the device
disconnects or errors between the two reads, the second read returns
0xffffffff and the helper returns 2048 entries with cfg->incomplete false.

That triggers WARN_ONCE(!cfg->incomplete) in pci_saved_config_lookup()
on the first unreserved offset, and because the loop continues, it
writes saved 16-bit values to reserved registers of any subsequent
extended capabilities.

pci_save_tph_state() has the same issue in this commit, though it is
removed later in the series by commit "PCI: Save reserved capability
registers in a single pass".

Breaking out of the loop when !pci_saved_config_reserved(pdev,
pdev->tph_cap + offset), and reading PCI_TPH_CAP once in
pcie_tph_get_st_table_size(), would prevent both the warning and
crossing into neighboring capabilities.

[ ... ]

> @@ -508,16 +488,25 @@ void pci_no_tph(void)
>  	pr_info("PCIe TPH is disabled\n");
>  }
> =20
> -void pci_tph_init(struct pci_dev *pdev)
> +static void pci_reserve_tph_state(struct pci_dev *pdev)
>  {
>  	int num_entries;
> -	u32 save_size;
> =20
> +	pci_saved_config_reserve(pdev, pdev->tph_cap + PCI_TPH_CTRL,
> +				 sizeof(u32));
> +
> +	num_entries =3D pcie_tph_get_st_table_size(pdev);
> +	if (num_entries)
> +		pci_saved_config_reserve(pdev,
> +					 pdev->tph_cap + PCI_TPH_BASE_SIZEOF,
> +					 num_entries * sizeof(u16));
> +}

[Severity: Low]
Can splitting this into two pci_saved_config_reserve() calls leave
PCI_TPH_CTRL reserved when the ST table fails to reserve?

If a malformed device reports an ST table extending past dev->cfg_size,
the first call reserves PCI_TPH_CTRL while the second fails and sets
cfg->incomplete.  After reset or D3cold, pci_restore_tph_state() then
re-enables TPH with all ST table entries silently left at reset zeroes.

Since PCI_TPH_CTRL and PCI_TPH_BASE_SIZEOF are contiguous, a single
pci_saved_config_reserve() covering sizeof(u32) + num_entries *
sizeof(u16) would keep the reservation all-or-nothing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215406.9853=
52-1-dmatlack@google.com?part=3D13

