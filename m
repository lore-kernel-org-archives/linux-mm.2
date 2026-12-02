Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75B8F606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkfWhxQP
Received: by kanga.kvack.org (Postfix)
	id 981136B05D7; Wed,  2 Dec 2026 06:45:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 959A16B05EC; Wed,  2 Dec 2026 06:45:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86EE96B060B; Wed,  2 Dec 2026 06:45:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 254E16B05D7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:45:59 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B4E521402A7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:45:58 +0000 (UTC)
X-FDA: 85498863996.16.ABD72E9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1119018000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:45:56 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fkfWhxQP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796211957;
	b=v9pWE0jbongHWCdwBxLfTvKn7c+deZVyTR4zli4Y9iUs7QyMDf1vQ+9bKSren6p2M+gC0D
	sL8alHghaQYdlJj/CWAQjYGWdJu421krAYdzdOqcJiWqXO+NNjJ+g9pW73KcfNVmULfOT4
	jUPSo5ZZmHM3cI3b7kJ3RzbmPYwSTDI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796211957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3kKyelT8Iic+USmLCpYxXUQohpsnv6YY9rRcpMnNsPw=;
	b=re0XpCJZ9aIJRANTnD9l9qDXANqs6gy7DyQYDTjlYSzgZzbJsidJ+j6h5mESA27KBtYcxg
	Kok6C8Oxi+fLTzvhIHQ5SNmttWDgaOLfiVswYYseewbO0rRBelK2EWwy95hwSbEblwuii2
	c3UKJx7eNZV4MKWV0fjGXiWs4OsIXdA=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fkfWhxQP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 767CF6277C;
	Wed,  2 Dec 2026 11:45:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29FB61F00896;
	Wed,  2 Dec 2026 11:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211956;
	bh=3kKyelT8Iic+USmLCpYxXUQohpsnv6YY9rRcpMnNsPw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fkfWhxQP0yio8lCunj1VLXR76A2hmLCicueloO37EzysdCZEjHhdgXcFuFlD/qwDJ
	 GkCR/+RgjJS0Sw8QX4uvwN9jwYmDGL4hKXnKfmDPCSYlqawYF+2XBW3U/MzvPvJxCo
	 hJYCQuDR4+LwlKWIdFpFaxgRX82Nklmuj26/wTZW8DF1IEvy53ldipB0QuXXLDzPlJ
	 7+9oVS7tSmHqMuf2D/mL2WWlgNIecEYTxR8OMYh7CnuVxyFYaBPNlALODHdiyHqKNb
	 4fY/1lRdJ8iM/9Cs14xbFrfil1NAymzT54Ee0EHFvbn0L+xAMJH1N/iJVA9oJxzuNU
	 AVT9VC5FZAS0w==
Date: Wed, 2 Dec 2026 11:45:40 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Paul Moore <paul@paul-moore.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, kvm@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
	netdev@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
Message-ID: <axAEv-44Uw5tOsBE@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 1119018000E
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: we9g9333jxweyir1nxkzosogo7frpeom
X-HE-Tag: 1796211956-612300
X-HE-Meta: U2FsdGVkX18KFyb2kxccr+sUfcPuX/torWek143c4jfTo/fY9+l50IKLplF/gHi1qeJsNscWZt2z0AoNtTJ7ee6vbAhW7Olxcgy5xvtxINshrFMzZqi/aCdD/X3uG0bMbxlsqDX3dL8Xve6M+3vLfqdATphy9Wn8Gf8QRxc3VkWHKLBhPZLfvDvCGfCtys1FtiddFOJ1Pj4o45u7JTYDPLJzLk7olpuVMWVDSnA8aYjIFZke+b8O1uxq2h1PdeEy366iFBQoqmUiZO3mmj+FMJjMxDI4fX8LvhFQRk+BT2nz3Sdb6yswLWAzx9sE7NsGhsFb4E0ifAp8Dp2PIBd4B/dETo2BrOnDgm4olDwRFdPw3K2Xiqvp39NoACcJvnw513VrPNkEqmOiHFFKp0XZQ8oqhiL8Xx6Y6MKXLm+XhIDoP+PP/B4h8e5Ocw7lBnDC3Aw/yecQoPubnGteil9/maiMKN/GzqupECg6DdGwArct24XU5FTkxZPNLh4sw9+S1WPiMma4buNlhJRXh/MK94EZcSH6gcQapRdgeXLxoD/JsMuWtO3l0f8DGKtXiHpY2pvJw57k63HTntXF1+nfr7aW6X7aY7ZB/Cq2bKK4KtCic4cYLRmqMFl16scxKjtZ7564u/Q3B0xU91mfy4TEzyJKwkLk/soxkzK5zlYCq5kdpRwzTphTwvUJiKapeul53/xb+JorI4yqUsvaAWdInS238j4JLfUzX71sKpqjFEVYgyCFA1tg7AQK6JnK1gNFgD8s46Sy7tfssQ6kUFmUQ8/FJ01LJ8L1gGGAbTZIYUOsSRhcykdPpQJTVrFv5/+hU4anZBmib85fG8kXaqMj33456grkMEfp9SwjnqEUSn8JKPix3xjNfLpijRBe2rcnZVsmElmpBvlnKAgJCFBOHzPJpCaDN4Ce+vRk47/4FpTmfzW5AYOUtg6PaFcxEs1dvwGZTaNvhOFLYrgDZZx
 5GZgEBo8
 ynmFsKCVbonrgTg1uMEIAewdKi3DtdhtyhyJIZE873M2NQOCjKp0g1wfd3Az4ht6mUlzQqm/RyIPUAuVAcu7Eoo0S4UrchyYbUrv4Zryr+31bL8oWyJh4QeuaHCxpeu/w0R0NVg9Wb2NhVk5bhXUPaxuR96KEg5wlQFzd8pOOZItG3EnQZsQWDVptS9pW0JSz+fjolH4wqCIbcouaQnLAfKccleUPHY/juu7FYqMWGptEi+mQkkr8yeE++RNbvaQe4VbLEZT8+SVhvxbIwWoFAKWO0OqlYPLqVM1hXo8asNc+R1NE+u0sqrqHit8LzRXTQW5eQQoizTlaf/QkqAQBOrVDnZySPEEJfL3RrAAB+Vmp8U6ONXKWbxmpOouXMjUzAxbEgXDwGiXCogw2DtYDgBArm+ryqF7BPyibULsR8Sa79yyzqjo7z177aq4m3ZaK/lpqHpxGEq07iUBFGAVTL6JjG6I6R2dT4pnI8lcWhqhqVmLcCzz6UOcQAy3JXzBx/cb2w5Gly+gj+mzVG1ra9+eB2GkZ9KWts3nR7UjWsfXgOf+n28gvVPt9HV87YTQePGVO84PUg8Z3D3Mvi0FTff72UHjcOMh2/ZC2vZDTHv3pWybEpGz+wEkgsBWd51u8D5oB6JJHXmOqkkc+E8LnAlunvRqk4/hrCpVeb9nr2T3y5covHbLRtPhUHBoAv6hf2gDyHRawXp0uyyuNb/n/R3Nwq2kLT7thdq+qQ/PgNouNgsBr+UJL3OywkFiTFla2tXfjrxRx0rZHuhk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> On Tue, Nov 24, 2026 at 9:04 AM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> >
> > Move from the deprecated mmap hook to the new mmap_prepare hook for the
> > policy and status files.
> >
> > The policy file only sets VMA flags and operations. The status file remaps
> > a single page, so use the PFN remap mmap action to do so.
> >
> > Acked-by: Paul Moore <paul@paul-moore.com>
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> >  1 file changed, 11 insertions(+), 13 deletions(-)
>
> Similar to the vma_flags_t patch, I didn't see this get picked up so I
> just merged it into the selinux/dev branch.  If you are merging this
> via another route let me know so I can drop it.

Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop it so
you can keep this in your tree?

Andrew?

--
Cheers, Lorenzo

