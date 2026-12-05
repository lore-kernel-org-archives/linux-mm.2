Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0EA7606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 21:23:08 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id B7D836B00EF; Sat,  5 Dec 2026 16:23:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B076D6B05B1; Sat,  5 Dec 2026 16:23:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CF226B05B2; Sat,  5 Dec 2026 16:23:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 664216B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:23:06 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D10521605EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:23:05 +0000 (UTC)
X-FDA: 85511204730.30.AB59E79
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	by imf05.hostedemail.com (Postfix) with ESMTP id DB1B8100004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:23:02 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=none;
	spf=pass (imf05.hostedemail.com: domain of lukas@wunner.de designates 83.223.95.204 as permitted sender) smtp.mailfrom=lukas@wunner.de;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796505783;
	b=XWLsRNcDmL4jJMXvMEK+n9522zkL9aeM9vRS+M3b+UCuTBpP2/T50VDFKm0dwSOOUFDRSe
	mRz3Ua8JTo7rJ4O8zOPsIFysVApUVHI6NjTl8+GFPCyYvnkt/YLxgCXXKHrbtOS3SRSx9Y
	lKSSsJSJOW5TnUHHsa3CAjO/D97XCYk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796505783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qDo+XyOX7XeNlBnkIuGp67YTov2fCVcIaVArAHDHB38=;
	b=X6BZSsZop08S20wl6I1xibkwfh5lBqIXB8mMSSoZzgq1L7rwf2Yn9DKRQWx5TtxytfjFF6
	eqtGOnMCTF9kVVpl68Jt74JEsDOfJWLgzqJeBmaR5GpA682rzrXMuu+QqcL2RNNoUDW9Lv
	rqH/XpZIlLXtx/3etJTQSNOzEbHkdp4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=none;
	spf=pass (imf05.hostedemail.com: domain of lukas@wunner.de designates 83.223.95.204 as permitted sender) smtp.mailfrom=lukas@wunner.de;
	dmarc=none
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 1ACD434E;
	Sat, 05 Dec 2026 22:22:59 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id EB8DC606FACF; Sat,  5 Dec 2026 22:22:58 +0100 (CET)
Date: Sat, 5 Dec 2026 22:22:58 +0100
From: Lukas Wunner <lukas@wunner.de>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Alexander Graf <graf@amazon.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 04/17] PCI: Save PCIe state in the saved capability
 store
Message-ID: <axSAst7RrbhjpzKg@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-5-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106004218.604799-5-dmatlack@google.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DB1B8100004
X-Rspam-User:
X-Stat-Signature: m398xxf1rzz1ehjdirp3fen4d8dkcjr1
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796505782-801470
X-HE-Meta: U2FsdGVkX194ayBOYmwjjoyA+I0FKbwVx7Nkv8QB1ZUbL9QgtqN96xrkLORreVwCm+5FvBzV28p1LTMerS3exLXQux8PuWD4zJn+fWLim/5J0QIEn8ly+jA1eumfaLYG7YX1Aj3IwXlLy5y/jcDJt3SDJ1aiFPeXzIpF6Mfezq62+nZAUg6vhfEu6zPKTvVYBs/VTBf2XvR0iTUdGeijKv9stm2jOZSUWTCI36biRLwKk/qyxy9iU9jaVQkgUHMU1cNkbOYY6S5JyCVchhZYxCSReEHePNe1QaylL7YYSow7QAGJR7qmQ2jNoPXB6SqrQypb4o+vV/4hs8w4d2oxb9KdrNPzzdtTcWa7QrqcWPDnAAcVXXgIXIJQMmKMm8FdB1+GGc6yZCNyuHqRqaZLLTXbtTo32ghvyy1tPBbNtpi6KJfFGRW2jHOP6RXMjBIskPv60BmZgWNwo7S5KgSWe2eIe7t7mrWVvw1jvbf1SpxNmi4Gfm6wGXUR2RU6UbaZg10m7z8PFQ+IyXdt8JjkpaolMKzRfme+lbe8WEXntKaeyT9nSFKTie/6QAG8MTPcxDPpk3Wbsiednm+5Fnvkw6hScSARf1mswd3ObsaWkGoGktnyzN5ye+e0nsAQshvm5SIZGCC7//VYsJhASP5KmfEwxEuXtOWfIo6IGoJ0q7uL539DzOQNJr6NEuEpOzx7jAq4EtMS5NY4+dzi5aujpQwZg5LZm2QXleTUpRHEIAxV4Kt/xBHoUiXAfam8pYOmt3d+em06Q7QiJhLi+/BEMkgJyxUEApdXwU0MuPKR0yQLK0qI9Xxy/pWHX30jOif0NKkZp8dxogPFFKuzqYdVQfVeFIg6RkH1Qdo90jp4a1KVN419q/pXtjG4Ip+0TNjylsHd3Wm51/2xkxXo35m6KOofAh0IzY42r+RYoyU2X7CylZbIXBMv/NXWggPen6vXt2QeJJB/XvpdYKhgwPK
 IQjhDNl5
 XqkZSgIUirPOslCmJArCAY+1uJoqbgbtm0A1/yAdMkcVDJRubwbUChLeDS2kStJmdAgOQXQ1bIjnXLe/EIptz7eFBzysvnxXT2VpXOlNoK9B76cizvMcwKskLv4WKDYhhzUZuGJ+a9nLqoB4Ys+mKdzWU8pjXorLUW5N7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:05AM +0000, David Matlack wrote:
> +static void pci_reserve_pcie_state(struct pci_dev *dev)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	if (!pci_is_pcie(dev))
> +		return;
> +
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		unsigned int off = dev->pcie_cap + pcie_saved_regs[i];
> +
> +		rc = pci_reserve_saved_cap(dev, off, sizeof(u16));
> +		if (rc) {
> +			pci_err(dev, "unable to reserve PCI Express save state (%pe)\n",
> +				ERR_PTR(rc));
> +			return;
> +		}
> +	}
>  }

The code comment in pci_reserve_saved_cap() says that in the
"off + len > PCI_CFG_SPACE_EXP_SIZE" case, the function fails
"silently", but here it fails with an error message?

The other two error cases in pci_reserve_saved_cap() are both
caused by programming errors which result in a WARN splat.
An additional error message probably doesn't add much value.

So maybe get rid of the error message?

> @@ -1873,14 +1891,13 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
>  	 */
>  	pci_bridge_reconfigure_ltr(dev);
>  
> -	cap = (u16 *)&save_state->cap.data[0];
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		u16 reg = pcie_saved_regs[i];
> +		u16 val;
> +
> +		if (pci_read_saved_cap_word(dev, dev->pcie_cap + reg, &val))
> +			pcie_capability_write_word(dev, reg, val);
> +	}
>  }

The API would be more fun to use if the return value wouldn't have
to be checked, e.g. if the following was possible:

	pcie_capability_write_word(dev, reg,
				   pci_read_saved_cap_word(dev,
							   dev->pcie_cap + reg);

Or alternatively:

	val = pci_read_saved_cap_word(dev, dev->pcie_cap + reg);
	pcie_capability_write_word(dev, reg, val);

Naively, one would assume that the purpose of the if-condition is to
check whether the word has actually been saved before.  But that's
not what the if-condition does.  It once again checks for programming
errors or a nonsensical location of the PCIe Capability.  Perhaps
it's okay to just return 0 in that case and emit a WARN splat
(or fail silently for the nonsensical location).

> +++ b/drivers/pci/quirks.c
> @@ -5561,27 +5556,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
>  		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
>  		if ((ret != PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
>  			pdev->cfg_size = PCI_CFG_SPACE_SIZE;
> -
> -		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
> -			return;
> -
> -		/* Save PCIe cap */
> -		state = kzalloc(sizeof(*state) + size, GFP_KERNEL);
> -		if (!state)
> -			return;
> -
> -		state->cap.cap_nr = PCI_CAP_ID_EXP;
> -		state->cap.cap_extended = 0;
> -		state->cap.size = size;
> -		cap = (u16 *)&state->cap.data[0];
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
> -		hlist_add_head(&state->next, &pdev->saved_cap_space);
>  	}
>  }

Took me a while to understand why these lines are no longer needed
(the explanation is buried in the commit message) but this is a neat
simplification.  Same for the ASPM changes.

Thanks,

Lukas

