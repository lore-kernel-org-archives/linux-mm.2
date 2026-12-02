Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B583606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS+4WfHU
Received: by kanga.kvack.org (Postfix)
	id AC2C96B05D3; Wed,  2 Dec 2026 16:06:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A72CF6B05D4; Wed,  2 Dec 2026 16:06:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 961926B05D5; Wed,  2 Dec 2026 16:06:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 619AA6B05D3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:06:14 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E452C12024D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:06:13 +0000 (UTC)
X-FDA: 85500275826.01.9865E2E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 48B6114000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:06:12 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PS+4WfHU;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796245572;
	b=l1vfsY9Py74ccU6Fm/iwR/GmO62KNwHiHxnZxostolnjT8YNoSTZaZcnhRHS+MTmYrOk1c
	9awEN7fAqeASLiw8UsJ9kuaoZ6Uxk0c80mO6lDimNPbA8rP4BMI6QcV8G2onBRtLN7g3/I
	ASBZGh1IPZU5IEDsOSZ4TY75nC9OqeE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796245572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kZMAtHrdfjezJivrZLICUFsmHkXfik2AMEUuuPfiWDE=;
	b=hmfFbPKQX4ueK7Scsy8295c7KnadALaMD+4JbdmqU6/aKv8h2b2pFu6EJssPrxorPPe71K
	35miTh0Q9Y3Mpz5SxilnSKqqDYhySeCoK7dIeR0pcldtWfIk/yY099ijWzRr6U2hc+iSij
	4GNaooAdxUItlOkXs3LHQxzlx0nN4qs=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PS+4WfHU;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD01261B1C;
	Wed,  2 Dec 2026 21:06:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42EDD1F0089C;
	Wed,  2 Dec 2026 21:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245571;
	bh=kZMAtHrdfjezJivrZLICUFsmHkXfik2AMEUuuPfiWDE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PS+4WfHUp8ljOXns8PqbGCG5n1Fn9HD7kETdXjFgh1D0uf8O+rV4HPaP//EQwil2f
	 bNvwVXKTtY5ZKNsNROHupHrZxIO2wKK13gWDYM1d8fE6+nBd+o3tvNB2HH/pNTyd/t
	 Hpc9zoUeKIHN2Z4J3XS7/7M+YVcyNc1MbHd2+v+0EGKOt2JDY8Rm7glri44aJAyauQ
	 1K3K1zR1eVxow1bUjzGN90RYnPtU+B2lT5zETITx3BGABidi3da3LedHUT25LJMfq0
	 vuyvLvykftM1gUyl/qtGI4tXpaRi//I4y25x9zMxF9TwI8sXueo0KD1qt66zaVL6Aw
	 89Fhua5zosOhQ==
Date: Wed, 2 Dec 2026 21:05:53 +0000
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
Message-ID: <axCIH8JzS6jRtFtg@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin>
 <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
 <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: tr4ogtbige9zip1bxksw8b31c4x4dpmp
X-Rspamd-Queue-Id: 48B6114000E
X-HE-Tag: 1796245572-891833
X-HE-Meta: U2FsdGVkX19G9uzIn3CmYM1m03sCyltOUrStOmHgPfdaTzZFljI8RQ2lLFW6A5xlVxj+H6ptQxzkvBRqAhKzQeKn97nMJEE8jwTPgxC2RTzg0eeaycZWVEzEtrn5Ex4WmJHA9sNHRI6YCpb1+y34nA5tRd4GLXlCiSuILuKE8kVc1gtWG9Po0QhyOSTYpCQ5yqR0ON+F+92RadJFYdRloskAu+OCqkgIFJE527KiAl0RVS3DJobihVuLOC21iYtUGB1vfZ84j7EerT1xfi8wZFxH2YZNz3NAoZ/ne0pWCSKteC70NFVKvLldijOYBDOri9i4KxNCLRatPf5Xo+/4pfUUHreGh3cylxRsufzQH+gM8K1FIWrEZX7OSkU/SXEHs53auwNi8qCuAejqPGJEIjau19puhUL5uS8J8b3hkhBx/wV9XtAae39QVugzAu0p6zFCmsbQ4PGGfQ6saONtShBlIpTQxeR0CSj1wgZ4PF7RAdVCaOQzC5X5Bdichb/2olkjdO4uPtGNOfcqPIraBMI92GeN/ALWPf+Tcq6zS2llEoEnBdgKiIp887Y1rYEvh79Y4FvrWfyj9/BjM0qkpCeB6OamROC7UAPXw940QutaTSv5G0sbSLV7YElzgtVhxR+kKrQBv11eoqGymOsbCCxEhHsKhIDTvGpy8F5nCZLyFabBGxI9jLcvOWrXqaU657+6JfdXnkr72+CFpUW2sTw3BlwK5gDb5usNCulAdKacevK/u+HcJKAXYJUFUGT+SapmQPkU5D8FfLl1ogu6Rkte/uPbJQP1ktCZdcgUmKcyblSNd0ariqY+iHy/D1TIOBi7csOKn/DsDnbUgTGcIKG425PCDxGt5F4Hv8THqfAuJAU5CWJoDv54E+d2tDb2q7b9Jz693JFha0E3IEDI8ibVvf8gS4Kgypraj1JczngxJo5048cBE1omOjf3ifDjqq4r5v77+xFaVXury8A
 pwKOiNyf
 /0ebvnvZ+foFKL1h3SDfnXnP02luODqc9auYqjnKxIt9sm3hv8N3kfVMkiSet9jYPPpVlEve1betMqAgPDpmEFBqbHjugTjxK7HXuBrEwNJAGmBrrxjsIfcKls/35mNGREBmZgvyfiFeKL/YP9Nh8Oicx0CgdrrgAvptvoG/NY4DASUNhwf8Ob75vOuPvOjB9SnMEcO/UqtQLnWjnsi8G/JPEa8ieUmoH66Mf1muAqELH3BD9mSLw94mZWwO2C0JZ8I8q85eZYtp+S7wMvWTP7ZXWFkWCemkPGHj3uPUJN9ZUS/k5aQWpyb4myU73Xok3mIwJazUmBQlUiVQkL8upzHqDLu23MB6n3393Fj2AWgejNzBylkwvYt8US6TQqJiwxjnOSbl+6xgzNUHQhVg1mYQHt6/HnpP0CcUxOlqzzcbkgvQB6SDuo5MbZapigcZ5bye0GDRuOf2VyI2NbQD/ApglTVxtG7gOx66XAGP236xfwMNU+uPsHzQvCl5YeLnY67BmzacwseB9WOVWuTc+MapQkeRYeOfOO5lVBul8PP7EhHq0PJZdN+95DdiFfaJbZyd+P2VqEBuiGisSAj23NmY7rNmR1sqeBRW2KDFzbpvUmBThjjd9pXxELE2RmypPJzCwroEup4E+/gGczzYMFjVjbBIQJaZMPdPQsUEkU5ilZvKD1PWqMWmpPnkXnrk9O2lXrASHaXBAKhw+xfx7gAUs2ixhA3qJNOnFe+xWPxAS3gfOvzfpt57/kRLYcv8UlUE6wJmzVexMYhZxGms5u9nfNXdIl+FOJ+ihUvWKQ87Mlg0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 04:04:18PM -0500, Paul Moore wrote:
> On Wed, Dec 2, 2026 at 11:47 AM Andrew Morton <akpm@linux-foundation.org> wrote:
> > On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> > > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > > On Tue, Nov 24, 2026 at 9:04 AM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> > > > >
> > > > > Move from the deprecated mmap hook to the new mmap_prepare hook for the
> > > > > policy and status files.
> > > > >
> > > > > The policy file only sets VMA flags and operations. The status file remaps
> > > > > a single page, so use the PFN remap mmap action to do so.
> > > > >
> > > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > > ---
> > > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > > >
> > > > Similar to the vma_flags_t patch, I didn't see this get picked up so I
> > > > just merged it into the selinux/dev branch.  If you are merging this
> > > > via another route let me know so I can drop it.
> > >
> > > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop it so
> > > you can keep this in your tree?
> > >
> > > Andrew?
> >
> > Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> > and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> > merged into selinux/dev".
> >
> > - assumes that the patches weren't dependent on other things in that
> >   series
> >
> > - assumes that Paul doesn't lose the patch ;) Not a very trusting
> >   soul, sorry.
> >
> > Traditionally when this happens I hang on to the mm.git copy until broonie
> > says "duplicate!", just to make sure it's safe.  I'll come up with a
> > less disruptive way of doing this check-it-didnt-get-lost thing.
>
> I'm sure Andrew sent an email when he merged the patches into his
> tree, but I didn't see any comments in the patchwork series saying
> they had been picked up so I merged them last night while trying to
> make a dent in the review backlog.  My apologies for the confusion.
>
> Regardless, both are now in the selinux/dev branch and will be sent up
> to Linus during the next merge window.  Please note the small tweak to
> the selinuxfs/mmap patch's subject line.
>
> 7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
> cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

LGTM and thanks very much for taking these :)

>
> --
> paul-moore.com

--
Cheers, Lorenzo

