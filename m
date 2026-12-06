Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08211606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 11:40:32 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 2BD476B05C3; Sun,  6 Dec 2026 06:40:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 294966B05C4; Sun,  6 Dec 2026 06:40:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D2766B05C5; Sun,  6 Dec 2026 06:40:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D06086B05C3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 06:40:30 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5CDDAA841B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:40:30 +0000 (UTC)
X-FDA: 85513365420.20.00650E9
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	by imf05.hostedemail.com (Postfix) with ESMTP id 202E1100004
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:40:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of lukas@wunner.de designates 83.223.78.233 as permitted sender) smtp.mailfrom=lukas@wunner.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796557227;
	b=UukMEdJZQ7Z8c7uFYSH6LctDsvhKhjF4A8OMb+HbWXQIKhTVPR/v/lZKzyt7yLH83fIW69
	2DOoTc6ctJCk+eNoi7XbJCYLMlaiM851y3PlYSTRtTSxvWd5oKz6GXCvIy7rk85ZV990+r
	tSLkvXY36bx3gwpRoHwbjTTGvByi4pI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796557227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XiWuagX0WuZLpnk92PhYRrN38pcaY0leP4evGn53wFg=;
	b=Dltn2d0RgwaumL1Zqaoe4C0L/r/2fXb9laTV++/ss6wrLqPIxH92YxAp1bdst+u6Se1bcA
	VtE+QW2z5DxXjcEKCDIGOPSr1eVbtyL33pE7IjkIozvrCj6wm9rAAvF2o2hYF4wOKNVqSK
	VdNyP0KaIg4T4INeGqskEfQmg03DWpM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of lukas@wunner.de designates 83.223.78.233 as permitted sender) smtp.mailfrom=lukas@wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 6E0E578C9;
	Sun, 06 Dec 2026 12:40:23 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5573260208B4; Sun,  6 Dec 2026 12:40:23 +0100 (CET)
Date: Sun, 6 Dec 2026 12:40:23 +0100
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
Subject: Re: [PATCH v2 08/17] PCI/AER: Save AER state in the saved capability
 store
Message-ID: <axVJp-ZdbKErCpdd@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-9-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106004218.604799-9-dmatlack@google.com>
X-Stat-Signature: 6uuqjtz8f5torqcz8utzjs7ubib89eh1
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 202E1100004
X-HE-Tag: 1796557226-239859
X-HE-Meta: U2FsdGVkX19/Y7Im0caBlDyB8MHMvTln09KAdDXyDH7kf8zni+q+XQBvyMkqnv+RzjFZwwPxCtVNudjuPVfQjsv5+fD/dYeA3VH+G35Xh8dI2M5uumUnX3T/9td9lu2K8Jjk9P9R31aRjcoXMgugIAl27OCJQkDmwK1ILO393b7+NJzoCIizZdRsb0x7JZDhKZtnORyLJMjgkG+RXHzuYQ1YqWeThxvmen7gH7Itpf/3JHeUAvt2YeD318NFKps1Cg6+k1DLyswmplqn4aH7tGuebHNiOGNy3EvphuFrsS+uSR72CH213gZhX7f0w2Id69IRHJTmqHCLiTrL7IuZwk1we2X+dy7MFEp3r1F6dGV9yrqc9LkiKjKkxKwyEwhTgAr7pO1VypbfWNwWE7zVBgpl1Yer9qwAqTODsb4TxJ02LV71qizrCaanvWmAV4Z49mrrMVRF8pP2PrKPJJOfKqoktMBc1Vro/7cWRuIdeRqeCAMZQkYrPeEwn3jkv+j8sMuisLo5CUV4vdJKwI1KQEDU9pURkToS9sLlv5UC5TzUdZalHNsa9Wy1slBUNjrgmi1z1jRwtGygXjddqqbSWJdiWxMPtGHmdHyNQjqA3bHQxFIGh3JUDEBHQrp0RY67del/cXa22OdY4Wso54hicGyMIxgXRjAr646DnMjLiveQGZzbUfJawP/NFwkxplZGS5gYq233WGJXHCNMVY4pP4KQTMK6FiuCeq+p1Br5FGO/D3CyVQbHetBBhEVngCesiWZXweCIldsvo36wKK3umu47SUBD5Uy8JOaEpkyr7gzFfRCuTxVerS/6tqt4g8r6kt6FD5EirX2ysrUvIUsYFKnbJ7h3SNQDo8om9tYT2LtuiEaGGnTzRp573KocIH+cDQZ0PVE5yu5LcA/bkMqnXOlI6kFN4mCC9xP+ApI+OY3GB7oN62i2EJTQigomxGgcGsDK/a9OvXWhQ8cXj+n
 jb2M0k4b
 gI+0NSN3YlIPSA+uKWlhgkocSlVQUw36i12XSWJQ2+hoGCN6mBZKYKEMdbnlrI7e2Z5u4FiRGqGOHI9+sYr40JC4YIWbF6QToCPZn1FPqfhXLsYkRi2op8LVChpTy5Akfga2TXbrXDUKNDNc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 12:42:09AM +0000, David Matlack wrote:
>  void pci_restore_aer_state(struct pci_dev *dev)
>  {
> -	int aer = dev->aer_cap;
> -	struct pci_cap_saved_state *save_state;
> -	u32 *cap;
> +	unsigned int i;
>  
> -	if (!aer)
> +	if (!dev->aer_cap)
>  		return;
>  
> -	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_ERR);
> -	if (!save_state)
> -		return;
> +	for (i = 0; i < aer_nr_saved_regs(dev); i++)
> +		pci_restore_cap_dword(dev, dev->aer_cap + aer_saved_regs[i]);
> +}

I'd keep the local "aer" variable, both here and in pci_save_aer_state(),
it makes the diff smaller and easier to review and avoids multiple
dereferences of dev->aer_cap (unless the compiler avoids that
automatically).

> +static void pci_reserve_aer_state(struct pci_dev *dev)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	for (i = 0; i < aer_nr_saved_regs(dev); i++) {
> +		unsigned int off = dev->aer_cap + aer_saved_regs[i];
> +
> +		rc = pci_reserve_saved_cap(dev, off, sizeof(u32));
> +		if (rc) {
> +			pci_err(dev, "unable to reserve AER save state (%pe)\n",
> +				ERR_PTR(rc));
> +			return;
> +		}
> +	}
>  }

Same comment as before, the error message seems gratuitous because
either a WARN splat is emitted by pci_reserve_saved_cap() or it's
supposed to fail quietly per the code comment in pci_reserve_saved_cap().

Thanks,

Lukas

