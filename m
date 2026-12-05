Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E2F0606A333
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 08:59:23 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 7B3386B05B4; Sat,  5 Dec 2026 03:59:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78AC56B05B5; Sat,  5 Dec 2026 03:59:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A2296B05B6; Sat,  5 Dec 2026 03:59:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 453C56B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:59:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B92A9120179
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:59:20 +0000 (UTC)
X-FDA: 85509330480.17.6962A32
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	by imf13.hostedemail.com (Postfix) with ESMTP id E521720008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:59:18 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of lukas@wunner.de designates 83.223.78.233 as permitted sender) smtp.mailfrom=lukas@wunner.de;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796461159;
	b=h7t0ZV0zkBdTDroG4FPafpt4UB2X3PqlTX2PNvv6rHmvaYuHgon/3/TIH5ric70RoJaBeb
	pcwUNUQ55R/HWjM0MYO99dO+94V8xQW1ARTgF4g8SehnqDJxlJ0f6CMnaNqZhWXuPCR5sK
	G8ReWibsHfQUqmvm4jbFqESyW0rcsco=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796461159;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=agcXenA3WQkAklD3Y3bzBipOip2lPc+pJDXXsMiPiik=;
	b=1a8gkQqG3hSA/YJRzAGnxEzXLNeYjlWWLcrSchzmA3EINIV8p78qFz4v295dWmviTTQrHG
	/zYgWlRaLb8k76lIXUGSWAaZRef0TxgTE4WewyyQZ2bjV1ZDcDNoysTNgZr1GlX8EcG6Ij
	5R3ffP6M1q8R30vO7SaFyoNRBSIKvhU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	spf=pass (imf13.hostedemail.com: domain of lukas@wunner.de designates 83.223.78.233 as permitted sender) smtp.mailfrom=lukas@wunner.de;
	dmarc=none
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 0FEEC10610;
	Sat, 05 Dec 2026 09:59:17 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id ECD68602D623; Sat,  5 Dec 2026 09:59:16 +0100 (CET)
Date: Sat, 5 Dec 2026 09:59:16 +0100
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
Subject: Re: [PATCH v2 02/17] PCI: Add an offset-indexed store for saved
 capability registers
Message-ID: <axPSZBcskpnb6LxA@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com>
 <axL-e_DkBm68Osg4@wunner.de>
 <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E521720008
X-Rspam-User:
X-Stat-Signature: xnu6fc3pebydzotdd6x3opjqj9nxb4wt
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796461158-764700
X-HE-Meta: U2FsdGVkX19eZcrebSy5ZyCFNcefhju6Q9lodsOfOKGLXwxCu65PSeogVT3+rCa4aBXhQyW+e+kvphCyc6HMbwNkzZ60TaSEuDuRNvG8/RdvtyDwihOMatYD6wOnnzXRG15zN60zaGbvB0wjzWGX5nwrc6cBbNXzoD1gz/gYSbucy0bwFlYcNjRZUIqkOVuTbCxiY7SdSC3qQSnEA5nSDrD738QWIbu1ymDvgQ+jqux7qY1crGB/IXZLlu5GPVUFVWpLRgVTGq6+Rl0LCnR9h+xD9SEDtNjvzrI0sLE0PMWBK9KTvzlLh0NMJUIK9J48waRgpJNnj3u6MWNTHYIVjqQU+42H8nsAnX3oP+ygoA+kb0iwoii5/mD1d4SNP1vJBc/oRUZ5aNDKjR/2igzdd/naI/hSAtFmLKFr11XQNV8J3tbJjpve+aZ4C1o1QrFnpnB/1+CHIFGioyw6M8z6ENhzI6918hrfFEo1khCWmED4eDBRY6X6zqScce0odbdPsALDDQmhbIHG8SOrIUkUh7Oq0OxIFYF77uz/OBZc/qTjuzPtvkrFbjWzvjkku7y81kSefe0xliUlbKSVB7V1gUQTibyS8T22g3FpZusQCTFnTeTEPePznlR+lIHJi6vdN1/WhuO2UWsJ9JLzqDfvdXmoluNJvUzap6yy9KnhYEpJbOxd3dRlxPhKrAAkCVE/OWuOaWCdgjNWL9b+Ga5BBCrK9NnMxNl9CL9sDjCXI5XMaVBOZvHl4CLJUH3ldo7dQndbzJ386iPr1Gf+HV41fmVEiUeIRuB5sZhOoN+PKnAS2LCL6j82guPhKXuuxVPL/GwHQxc5F3mL7taBa8zEyY1+dhfSy8JidRpY6sYSat1hL/fkKZIOaNCydwFdDd+7bRGyQytk4BCxawm4jNlZN0eTQEoNWZiN2vvio58D8fDkZilIAzo5ik+9AF0CsCHay/T+vNc34iI3HoDTYzO
 4KMhbvI1
 TuIiT+Yr2epOAv4knlDsaWMMWhxajOGFQLfkyV4dc+XJlahvwqE6BnD76rJBlTYcsJtz7KJChRN24Fwu6PO2XYMgKwyA6TVzTplt9XAEJ1jiCMobdkeV7QJ8Jba4bVtNq9dBYNsABTrAxV2qij9zIThfEeoia99AdIfhX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 03:22:45PM -0800, David Matlack wrote:
> On Fri Dec 4, 2026 at 9:55 AM PST, Lukas Wunner wrote:
> > On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
> >> +/**
> >> + * pci_write_saved_cap_word - change the saved value of a 16-bit register
> >> + * @dev: the PCI device
> >> + * @off: offset of the register in configuration space
> >> + * @val: value to save
> >> + */
> >> +void pci_write_saved_cap_word(struct pci_dev *dev, unsigned int off, u16 val)
> >
> > Another naming issue:  "write" sounds like something is written to
> > config space.  You're actually updating the saved config store.
> >
> > Same for pci_read_saved_cap_word().  Maybe "store" / "retrieve"?
> 
> How about get/set?
> 
> I'd like to avoid "retrieve" since patch 17 already uses it for Live
> Update, where it means something else
> (pci_liveupdate_retrieve_saved_state()).

get/set seems fine.  My thesaurus otherwise only lists "fetch" (for
"retrieve") and "stash", "cache" (for "store") as viable alternatives.

Thanks,

Lukas

