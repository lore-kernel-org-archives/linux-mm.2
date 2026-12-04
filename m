Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 059AB606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:51:35 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 2D4286B05B9; Fri,  4 Dec 2026 06:51:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 28A816B05BA; Fri,  4 Dec 2026 06:51:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 172EF6B05BB; Fri,  4 Dec 2026 06:51:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EA3F56B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:51:33 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 80DCD140329
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:51:33 +0000 (UTC)
X-FDA: 85506135666.05.0CFCAE3
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9CD7310000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:51:31 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of lukas@wunner.de designates 83.223.78.233 as permitted sender) smtp.mailfrom=lukas@wunner.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796385092;
	b=bvXRx4+KCGV8fLXgQ0ezOg19PNfnOVc+5fDK7zjaQpnMavv3d3RqcGp1r9gL6GhpIY7cnS
	nelgDRP1BR57ocbyPWoZAS45QplQpxjyqIUc0GV9FdB8Dr9O6Fw+mChz+1PULFMRSnuKHA
	nZ+kWHmXUZ49aKenLixcQEHb/RENBnA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796385092;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZoPvCtXc3NVc0GPzIHitfHV6h+XapQ6zBeUlOIxpmDM=;
	b=Mj+k3iZLPs7QWBsrWV57Wip697SReusVkPrBOG2+S/jQ8xGVbEVLqEZ0fMxWfXpK46OCdi
	vfQVrXJARpUP68mp7nQ/FBV25oybl5wBF512Gpar1ZefhcqxDAULwIZfPD5L+NpTXMfmst
	5Km3guJFDKMg4U3IZQ/C41dOJgzB9P4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of lukas@wunner.de designates 83.223.78.233 as permitted sender) smtp.mailfrom=lukas@wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 29DAF10F5A;
	Fri, 04 Dec 2026 12:51:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 1251760CF5CC; Fri,  4 Dec 2026 12:51:29 +0100 (CET)
Date: Fri, 4 Dec 2026 12:51:29 +0100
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
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
Message-ID: <axKpQb6kjwNRIn2w@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
 <axKnTqO7TXbMx43H@wunner.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKnTqO7TXbMx43H@wunner.de>
X-Stat-Signature: ubietthzd5a77yoz8f5fkd38bopbdnow
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9CD7310000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796385091-779780
X-HE-Meta: U2FsdGVkX1+808gR0oRKvWs88qz1hhrkNVwdlIeI+bmmIHr38cB2VF8bp0yFhzvg40A+3xX2615rRETpwuU+qGd8L0rx7LWKHJnB4sYk35G4Pvzs73Ti1e2wTWQQxH1tDihmuafyn6BYss/UyUtYBUaGmjGMIU8aTis5kga7gQWa6uHSGnimZgSDp4Mb8gMr5RvoB+eRpVu3W2dlPKacfEvo9PArVIlli3ILNlxH3q02Gl6DVist65AHmcCEeQ2wJ8/wINzzflWfhHPOEtMB7byK/7qn69MNJ/vmBBYEqXSTci2FbVLrUK7diB3BxdAi7LS671cygJu6pmAQsLpfXwABUReB50FbgrMx0rk9v4v4m616HXOXHaUGb6Tc2peASbjbPrqfCmO5Sm/6etu3WyMpEqnrjjnELMov1TB/gFvDJdd9N7PUhHpZXC90T6F8uzwOj5WAPvVP/bi8migTM4+b47DCGIIwGFR7oTo0vdeh/mnNQavk3Y+nw6xDBvP2lRCygQEcpFIUp5r3ho2fIa9dUgdK71Ih40fLwI3T2KrUH+596AHUI1vrHIvEl8v9QZfQ/Q6BdKReCn2eG1PFkfQRg3T/MZn14Klz/XIOHuJH7DXk7cL6HnNwN55WWbFz2dS+tt+N90DAKrEw/ZK32zZ/o7MJbZw5xk+5hpXue8shcS+3q4hvm+1jeL5wRhnxqYxGW4V1Qkx7ytVeBo+ToZU4VcqEIUJu9f9RutKjNMhRCI71DgyzXaIgqRyXVVAsP84qvhf/KjATQiPiIGyFcWXih5vL0uHSniQ79MlEVQJb/RPd3mOx9ziR958xOQuq1U9YCCkHGcrr8BzyXw0DkLfrkDfdiyMXnZ3oQr9EkclavaDneYl9QDT5lX4qAxNqD55NzGRhEtUQPbZH7h9/yelZM/8lb8NrygEFy13VtDJ60TaEjHSuR9IApLi/o09zS3WQZUgfpq4cK86tf1H
 XdWGBzcq
 58zevLNRknAuWXMczVLaErTTq2mmGRLdYLi8/yywiPxOGTzD21Bb3kvhpzkGbS1HRQkUN8Y5kcg3y2xbhWy6gPOeg8zxqK+2q4SS24MLYs50SwjxTaTwDOWC998k1A4yp9Ng1LN28AL2PrF+METXFKZn47bLwtN7N39Qc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:43:10PM +0100, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:02AM +0000, David Matlack wrote:
> > Allocate the DPC capability's save buffer in pci_dpc_init() rather than
> > in dpc_probe(), and report an allocation failure, which dpc_probe()
> > ignored.
> 
> Good catch, could you amend dpc_probe() to handle the allocation failure?

Oh I realize now, the failure mode is that save/restore of the
DPC Extended Capability isn't performed.  I guess that's all we
can do.

In patch [02/17] of this series, you're writing that this happens
silently, but I don't think that's true.  The user does get a splat
when kzalloc() fails in _pci_add_cap_save_buffer().  So they know
that something went awry and that they'll have to live with reduced
functionality.

Thanks,

Lukas

