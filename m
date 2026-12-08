Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82FBE606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:58:35 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id A93B06B05B1; Tue,  8 Dec 2026 05:58:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6ADF6B05B2; Tue,  8 Dec 2026 05:58:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A7EF6B05B3; Tue,  8 Dec 2026 05:58:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 818B76B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:58:34 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1B92E160BBA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:58:34 +0000 (UTC)
X-FDA: 85520517348.19.BA89841
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	by imf16.hostedemail.com (Postfix) with ESMTP id D36E618000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:58:31 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of lukas@wunner.de designates 83.223.95.204 as permitted sender) smtp.mailfrom=lukas@wunner.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796727512;
	b=BBtIBEJnXojQs9H365KUMMkKsvrvhxgjO49HpmXicVDNZRp3Q+1jCFnUy5tDSTkMqH8Sw0
	lWFTfkCAA0fS4FGyevUzZsNwOCEVjqBg8W/NpbxJSZckIxmrXql4uLPNUoKxjlTaIWHNCH
	jb169fIpPtoioBs/7KFIupPjyp2Rsvo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796727512;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BINqbohSRmvFXw9R10STpPZXSHqh6gaeq7V1idW8bnk=;
	b=4iCOAc5kzJ1RVBlOvMXbc2yC7XxuTKxqwmQvddbXgYQqWI9YGMu/+ruv/HTDZTSmLw8rbA
	ss792jq//pnFfWFQjOQ3+VVBgTanZJBfeZiTFir/Dpz82/SLpMbUaCLo6oJ68l6sGPDPrk
	iHWT09w5lloWBjshyjvyM+UJZf7nExs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf16.hostedemail.com: domain of lukas@wunner.de designates 83.223.95.204 as permitted sender) smtp.mailfrom=lukas@wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 65E76F4F;
	Tue, 08 Dec 2026 11:58:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 5A38E606F4D1; Tue,  8 Dec 2026 11:58:29 +0100 (CET)
Date: Tue, 8 Dec 2026 11:58:29 +0100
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
Message-ID: <axfi1ZbP0jth4yl9@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com>
 <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com>
 <axPPWzneNOTaBbiA@wunner.de>
 <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D36E618000F
X-Stat-Signature: s4n7h1rimi353s1ur4kr551zruuow5bb
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796727511-853081
X-HE-Meta: U2FsdGVkX18JmV+W2rHSNXqbRhvv3DB1ufea+x0PRIMS4rc+e5uQG6qXgK08xjLe4mjTB01KMVgfqT9LkkuBch29+zLuWw9gD+8Fmjmq9pyUGgNbaGflOgpiKIr3wQY5ppZM8REJ5N+IPS5eMklDND20x40qSZIpjdvJnCVyx1MwyxuZPRsVUtUF3X4zeaulI3RvYHIuTJOFel82n2VBKUePnN8K+DRle8qA8/iQst/61Zmzu96Jy8ck9fyJ65EQlrxN12J8Kg+0nTY6oaoRqOjI0ty+rVGS752rA+0487BEvgEvJ5P2ODKxERVhXU9a0b9hpgo8wUAHsrxoTcfZWruL5AA+htbQBBSQaeJGGCYVWi35hub/rYuvefWA/0uvqeCtiHGRsfkFRdtWHsb5Jxl3GY0kdXk2UwGso1AtvWqPZu9/s6hmNwE/ELC/DEbQeMGCHQTzMsbDds5ayPyYv9A9zQUompLB8hPgq1swZRI3VvNHHF0S0GUJ8la9ASFWNzqW8IcQzIIc9XKpWmZyNKn7SimAf0UnKsc3uH9/N5zDsAThEkXK6QewRK/j197eEqy/TjH7CNdwmHG/lQofYGQNG8lfKFkbuTy7cS8L3UeL3mcj924Qclw6GKl15e6sMI74zCfZdqtSKOFg8X9Q0hS4wfkAW1vh4bZ7udXQUJsoEti9f/BZGLbQccT1YZNuhfLayILe4WqaHO9C+joJphJR5ukF2EywdazjTXVjogjZc6+Iik2XU53KW0iHmA+iTk2PlmphQfsvZx3jNKSAr7eVVIBgUtdJsre56rQB2lCwwohaODnac2oM59jKUqrlAnShNMOo07WBNMvrJ1TEt8gYXPPvft2D64di3DezQBizzPqUKLZfYf73oCB+Y+i0/8qdm3XuTUIUro3H8v3Btcy1UFFwnerTKVqSU7jpxe5wng/dW+d9EExblS/pFRCJO3/5LHQ7OPtngeEwMrB
 62GPZ9qd
 GEKvXqfZFbi7SUx6Oc4I1MxzWMgrP1cH2/lfI3x5ZNjSJsvBgaT4yyByj7BuiTACD+WjiouKvEhC80dgtqEdlZik37mRoQqUgLe0554DfC4ZN9ZH/QPoho4XP3jZFN3pMrrt6auQ+oaPFeiivNpfXMKaBTepqeLmA8f96
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:41:35AM -0800, David Matlack wrote:
> On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> > On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
> >> My plan is to keep reserving DPC Control in pci_dpc_init()
> >
> > I'd be fine with that.  An alternative approach would be to allow
> > multiple calls to pci_saved_caps_finalize() and have it reallocate
> > the buffer if necessary.
> 
> I'd prefer to keep a single finalize.

Fair enough.

> Eventually I'd like to fail
> creating the pci_dev if allocating the saved state fails, so that no
> code has to handle the saved state sometimes not being there.

Hm, I'm skeptical about that.  Limping on with no saved state
(as we do now) is probably better than not having a pci_dev at all.

> >> The one difference is that pci_save_state() would read DPC Control on
> >> every port with a DPC capability, since saving reads every reserved
> >> register. My understanding is that a read doesn't count as modifying the
> >> capability, but I could gate the save on the same flag if you'd prefer.
> >
> > Either way is fine, but perhaps checking the flag is more consistent
> > since you have to check it in pci_restore_state() as well.
> 
> At the end of the series, the saving becomes dead simple: one pass that
> reads every reserved DWORD. I'd prefer to keep it that way without any
> per-capability logic if possible.

That's fair.

> But since native_dpc is set when the host bridge is created, before any
> devices below it are enumerated, I think I can get the consistency you
> want by applying the check at reservation time instead. pci_dpc_init()
> would reserve DPC Control only if the host bridge has native_dpc set.
> Then the register is neither saved nor restored on ports where firmware
> kept control of DPC, and save and restore need no DPC-specific checks at
> all.

Perfect!

Thanks,

Lukas

