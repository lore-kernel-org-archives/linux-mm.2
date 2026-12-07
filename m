Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C957606A687
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jUAqI2my
Received: by kanga.kvack.org (Postfix)
	id C2A8A6B05B0; Mon,  7 Dec 2026 13:54:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BDACB6B05B1; Mon,  7 Dec 2026 13:54:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACA656B05B2; Mon,  7 Dec 2026 13:54:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 82AE26B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:54:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F176F1C4566
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:54:38 +0000 (UTC)
X-FDA: 85518088236.06.D77F8F2
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1C5AD1A0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:54:36 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jUAqI2my;
	spf=pass (imf19.hostedemail.com: domain of dmatlack@google.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796669677;
	b=7a63uM/SqJMCtk5hJHt8ekuxzpmOcMr2LuH830ZTNUzjgAEErKhXRSlusA7lCYpejrMXbe
	SCli15KsFtD3PqHbMQEAo5lgktLch7jeELs57kVkD0epoUO2jOFF2uJc7fvh5WBBcfCK+0
	N5wMRk7eBDmqEDZ94ZlzTUGdU7mSKEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796669677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
	b=Jr2KPp3tCGDnRm0XWAY5NNGVjAhMNqbFBhUyIJ9SkDT9rvjUd0TQCvSaPfoDsLvDn64YVl
	BAtpxqbpQ8BvZqQNijo8ppWV6KG/MQY0hFMvSByYMVsSV9IpyfyzDoi08SBdfLNLlKR7ex
	MpVve+QnClMhrTcuOHHUWyHyasb6/dA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jUAqI2my;
	spf=pass (imf19.hostedemail.com: domain of dmatlack@google.com designates 209.85.210.181 as permitted sender) smtp.mailfrom=dmatlack@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b271e573adso1656564b3a.2
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796669676; x=1797274476; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
        b=jUAqI2my9c/bS41cVyGSF+uXk+cUCCDtvV6wXR3O2xjI+6V4a2XVqcCv38gRDCflKw
         8j4HPz7SEftV7MUySJ0ENxi+Rwy43085sjAy9sm4r8HXCK1UfmpZVcWFgWgOUK+vZorX
         ZGi9SPHJQHC2MBk00MlgM8OtEHTAE1WhmL/gy/S+8M+nlGuff72qxK/9HG8m4i/vJ8Be
         qMu5PIPoCEffiSjcxPGwm+xcCd9uCketj0Y0jBRmtum0PqZl5Dd6XJR4P/OZ4tUhGRP9
         9WlCmErVdeBs7sq+AoS/xx09jLtQbu0IViLeVCseVFV/bJOySPWTz3+bVmmqMWdcbx5R
         rujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669676; x=1797274476;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8s39BfSpRZ0DPgPHvPBHv4ihCpFyvBYU6qNxA906jOg=;
        b=RJjIJez5foEaSGENc+v7FAjz1UKW2GdQH7u1Tr/BeiqfHyh61J2q56qUT1/odXBMCz
         bIlOsE5GDECojciDsOgEUDcQqmFyRMk88o9ZC4bzQNFLeYHMvP1Ea/GUBcAlIWjZHyv5
         P2JAEVCl+YGzG+dqewDLzJ+xOfp/6mTApXzfWeoPS5bKQN26pqPOMfAjqf5P+jyfymxn
         Zm5wzOS6YjiglTKCl8mMjRap803jLAu98s9364mupZjaaxvuugOIDJv+iI/9qxFYy3cb
         uvJuFiMy8kSY1KUHDm0P66HgPKEQK27jraXqgzNHbQ5dr5XjgzhIsKFKLrOiccxfjNX1
         7tFw==
X-Forwarded-Encrypted: i=1; AL+hErEc1SVgU0YBp9lJZbd4H8VpApc/vpoGhdH/RN1seKcffXo/Q+081COVKxqjwE8i/gOoIU5hZBRmcQ==@kvack.org
X-Gm-Message-State: APuU4Z8CaJe2xqXqfr3JC597JGryLthj4jB/qIx2gTx0GbmIChGbFe3P
	e7btnARqBa4oMunxVq3b2p6LfXsA9eHPq/f//pPuIdm2IK4OamvyznMHF+I3trI8lw==
X-Gm-Gg: AZFdTZe/Aa4IkoqllkEaO+nId/YdQ08nI34z9tDDsKaStiOrRssn48WHHcl7JkT00RV
	Zy1hL+4I8wwyOpnivPcAaAXk0sbXGvyNOTfCh5lrf9nnXNkGx/uyeQq0b+ZdthpLI5rKHQH8ynY
	lHy85/al86UMN3wcLVBAsHg4W51XArbSjYDoaHaeJgy4Va26xj1+X9dUXmRycdfGELLMG+TB1+l
	tOQGx5LVXRLsVfz1TIohWGKQl63rA0rw8a/DHNzhb8M2RdnUSW9JuDhBnl2365PDygzGrjR7EMJ
	WG9AHoA/WcAGDEWw8Gj775Hr6DQYcrYRs3W0SyWXd6gedKmb+fhWuwnCcY2x3/3mEMcZ/eCfV/l
	HMchwOOWt6FcFFWp5ohx1ZFmPkKWtLxnoN3xzHfW9n/5xs4aK3aa+RkSoLJANepzHJovsOJxavl
	KtxD0cssHdoOrHadBGPVcHYf63KQrAwedcLyFVymKhQQaAZKhUE/WiSZ+eMU8b7fAKkeF2dj4IK
	6iYmU3QPpdE0FsBIiJjTYS7RWvn5dOOVO14O5G8DEgEDV4ofk+pAF/BdG06GVuMGZ+0GeTqRosj
	R/3h8bcVFVPpgTpn2IwlhdI3QtD10b/0j8MEEQ+5hNUiMlNmRmGz2MT8B/5RgE4x
X-Received: by 2002:a05:6a00:a213:b0:881:158b:ea8c with SMTP id d2e1a72fcca58-8de2d915297mr10046361b3a.26.1796669675252;
        Mon, 07 Dec 2026 10:54:35 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm6478790b3a.31.2026.12.07.10.54.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:54:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:54:33 -0800
Message-Id: <DNEQ8TOH2D0W.BLLHFV01LIKM@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 04/17] PCI: Save PCIe state in the saved capability
 store
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-5-dmatlack@google.com> <axSAst7RrbhjpzKg@wunner.de>
In-Reply-To: <axSAst7RrbhjpzKg@wunner.de>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1C5AD1A0009
X-Stat-Signature: gbc3zfoimkqj7h91d9cbejrf3mykrnwf
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796669676-845949
X-HE-Meta: U2FsdGVkX1+iMeo11H5YVhMWSpbKf8sWdjpydoIqlreorCpBGrUXwYUdpKVNWsPfeVEOXnZC0sklvz4bBlUdHedUqkn84eyhUh2Rh7ktqRBlP8iPBDR6kiVJyk7HmmgxgkjsTa2rKN9vuYggnrDxMCGKlll82FciKgUPdJqraM/rwxuMjh3j+d9DOIcuzLkp4yItFJEA62WAAniGO9MJIqc1kaln/zNImPlJ1oFA3c+GjwYvfSoQF/O6k4fsPRYFZtxEJB6+yXwgXZq2SznviQSYpY8KI9476p7gItfUHuNx/a47qCf2tDEiEYG2bf+AGEC/7wMV3DtQAVvUWBaoaJIrY0olSoLS34yzkKmCc63P32AhyHexmt1RKC9VRsDvzQv3xsk+3csWPvK9Fu+1UnSo88puIfIIJiPXgInHsm/Do8SMBBONuQLqRe4Qrl5MXjm3L6+w2Mr9bGaEzKuzLZbu7MXa6DGlEsHJGUaQmYN7nomVW4gaCsjKWIuWZuJ9ux3lKJcZYgmxBK/A7RMBuk9kN4mPjCMxnYvZtY6tJARxocsKrGi0zN2xnEhDleKdHYzL2PgdD7zK0Hw7D9O7LPYzsWinMbJ++8E7JqV+4JVd4j6TCd3fdMOgI8ePUqAO2Gol8N8u8rbYxE0bYfFR9q9IMZ0d0llXDvmSLXHS1775/TgbhPV5udmfl55xvRcU33cHHp5c0N2V7TgGgKHhqm6Fxe/k+rwoodK4kI7HN7pbCinlAfzipzppwzeZ95nhqxhFBG9t7QxeiX/fWc7layfuEuNwl03uMMVRrbwQH9z1s8p8Bn62USrxHzXYnPzjjYdbK61gAH+QbVdDWiBvSVqIpDcTiLEke/E3bvqVmubmBYYi3RpRWvSzYpN9PuvfKtIIdf/r8+wHC6w7mmP3aVNRiXyZjHojvHOO3HrIQmDMV7VuuDu544iG1Dbq/v7TPDuJ1TySz09JRgTIwxc
 yfKfbMkR
 e+XkpqgU01cDaeSLurUQUb1sU3kkiQ+CAC+49n3MmEjC8e2Edcb4dJ7NuHaKF4Ny0vxJXG4jr5glWKn0wiz+c87d9clSA0sqGhh8PNlSvVh4oAXOCTbTOpcVnpcvdRTY4qZEC2DPYbodMD/9B0bzaRmEkDizvxGciEATorGfRz5XZSDR+35AXZGd1rkVoyMrVtBuvImmIfIrl1BZf4MxYyj4ygq7OP1dGYZWntNUs2L018ZujNrK5VKcGrivu/bhF1ELusDwYVr4jOlmK57BkcySZC0F6hUiGXznx22UEXxPi9CH2IbBx0wbU28IaWtVTApDnIeFXGjRwpKc95utNgRHcGMBwUGcu3/wz5PS8e9TuP86TMI0VSaAzrNunGO7kMXrzSEMWKtQVgSfjvuZeo0nC20FzB9Avq88YRwa5gfOKdWyejxsA40xmA4ggVyvRHCfj/3TSnIYcrV/Btl/sRt93Drlk1on4bwm4KoH/jnGkgRmcDqhFTqBOBBIyDhTvsEntOY3SHi8YhJ8/VNNX01S5K90Qzv2mp0xy3wTYIdbnDp5jbf5Votoln+lARKrylC/kQ/Y0kTIT4+LNuEByu50pt2ERR2K/3AtZemcfW8GFJw7GeYGbUtvzhQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 5, 2026 at 1:22 PM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:05AM +0000, David Matlack wrote:
>> +static void pci_reserve_pcie_state(struct pci_dev *dev)
>> +{
>> +	unsigned int i;
>> +	int rc;
>> +
>> +	if (!pci_is_pcie(dev))
>> +		return;
>> +
>> +	for (i =3D 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
>> +		unsigned int off =3D dev->pcie_cap + pcie_saved_regs[i];
>> +
>> +		rc =3D pci_reserve_saved_cap(dev, off, sizeof(u16));
>> +		if (rc) {
>> +			pci_err(dev, "unable to reserve PCI Express save state (%pe)\n",
>> +				ERR_PTR(rc));
>> +			return;
>> +		}
>> +	}
>>  }
>
> The code comment in pci_reserve_saved_cap() says that in the
> "off + len > PCI_CFG_SPACE_EXP_SIZE" case, the function fails
> "silently", but here it fails with an error message?
>
> The other two error cases in pci_reserve_saved_cap() are both
> caused by programming errors which result in a WARN splat.
> An additional error message probably doesn't add much value.
>
> So maybe get rid of the error message?

I'll drop the error messages from all of the per-capability reserve
helpers.

The comment was meant to say that the store fails quietly and leaves
reporting to the caller, but a capability name doesn't add much. In v3
the store will print a single warning itself, with the offending offset,
the first time a device describes a register past the end of its config
space. And with the bitmap allocated in v3, an allocation failure will
be reported once during device setup rather than by every capability.

>> @@ -1873,14 +1891,13 @@ static void pci_restore_pcie_state(struct pci_de=
v *dev)
>>  	 */
>>  	pci_bridge_reconfigure_ltr(dev);
>> =20
>> -	cap =3D (u16 *)&save_state->cap.data[0];
>> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
>> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
>> +	for (i =3D 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
>> +		u16 reg =3D pcie_saved_regs[i];
>> +		u16 val;
>> +
>> +		if (pci_read_saved_cap_word(dev, dev->pcie_cap + reg, &val))
>> +			pcie_capability_write_word(dev, reg, val);
>> +	}
>>  }
>
> The API would be more fun to use if the return value wouldn't have
> to be checked, e.g. if the following was possible:
>
> 	pcie_capability_write_word(dev, reg,
> 				   pci_read_saved_cap_word(dev,
> 							   dev->pcie_cap + reg);
>
> Or alternatively:
>
> 	val =3D pci_read_saved_cap_word(dev, dev->pcie_cap + reg);
> 	pcie_capability_write_word(dev, reg, val);
>
> Naively, one would assume that the purpose of the if-condition is to
> check whether the word has actually been saved before.  But that's
> not what the if-condition does.  It once again checks for programming
> errors or a nonsensical location of the PCIe Capability.  Perhaps
> it's okay to just return 0 in that case and emit a WARN splat
> (or fail silently for the nonsensical location).

The if-condition also covers the case where the store couldn't be
allocated, where returning 0 would mean writing zeros to Device Control,
Link Control, etc. on restore. But that's better handled once per
function than once per register.

So in v3 the get accessors will return the value, and the few callers
that write a saved value back (PCIe, L1SS, VC and the Device Control
update in pcie_set_mps()) will check a new pci_saved_config_available()
once up front. Trying to get a value that was never reserved, or getting
one when the store isn't available, will WARN since both indicate a
kernel bug.

Eventually I'd like to fail creating the pci_dev if allocating the
saved state fails, at which point pci_saved_config_available() can go
away too.

>> +++ b/drivers/pci/quirks.c
>> @@ -5561,27 +5556,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev=
 *pdev)
>>  		ret =3D pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
>>  		if ((ret !=3D PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
>>  			pdev->cfg_size =3D PCI_CFG_SPACE_SIZE;
>> -
>> -		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
>> -			return;
>> -
>> -		/* Save PCIe cap */
>> -		state =3D kzalloc(sizeof(*state) + size, GFP_KERNEL);
>> -		if (!state)
>> -			return;
>> -
>> -		state->cap.cap_nr =3D PCI_CAP_ID_EXP;
>> -		state->cap.cap_extended =3D 0;
>> -		state->cap.size =3D size;
>> -		cap =3D (u16 *)&state->cap.data[0];
>> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
>> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
>> -		hlist_add_head(&state->next, &pdev->saved_cap_space);
>>  	}
>>  }
>
> Took me a while to understand why these lines are no longer needed
> (the explanation is buried in the commit message) but this is a neat
> simplification.  Same for the ASPM changes.

Thanks. I'll move the explanation into its own paragraph near the top of
the commit message in v3, here and in the ASPM patches.

