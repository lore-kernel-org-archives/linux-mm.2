Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 960D5606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Th2WGZmr
Received: by kanga.kvack.org (Postfix)
	id 975866B0737; Thu, 17 Dec 2026 19:21:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B0776B0739; Thu, 17 Dec 2026 19:21:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 778486B073A; Thu, 17 Dec 2026 19:21:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 46F896B0737
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:21:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C789D80503
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:21:39 +0000 (UTC)
X-FDA: 85555200318.03.AE40BE6
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf16.hostedemail.com (Postfix) with ESMTP id 005D8180006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:21:37 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Th2WGZmr;
	spf=pass (imf16.hostedemail.com: domain of vipinsh@google.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=vipinsh@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553298;
	b=xTSj6suRGAZFN8JwdAYmAZw7MYzk7BTne1QImdISYnS1DfU4yQH6JmjFRTrOqKMIefeN7q
	n199+tARJY5z7EjcM2t5y2KRU/s5yJtS5pDOgrj/aqr7afbSC6Kg4Mlfv8P2lDASyRUwZq
	Ys61YIhGxRWfOA5jHeA5Vbryi0gSAmk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553298;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
	b=hunPxREpDJN5FtUivqq/N/qoZgpojS5ODytqFLcER+QMTYbjVCMJnfKdiKo3qc+32mrDEj
	/QKnuAZBCqTKmMthrVkUx3K2NUIUuSdqtSUYg9Aj8pbP0ntxvDqkdK81f+eN7SPOYavl1o
	G1+erFpXpACz/v+sP9ljNlUmPrbPS58=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Th2WGZmr;
	spf=pass (imf16.hostedemail.com: domain of vipinsh@google.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=vipinsh@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f146d5607aso36205ad.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797553297; x=1798158097; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=Th2WGZmrzr4LoVDqA9PtM7DJPqfPqOCgpJgGt5sqe3lOp14fTAnveyhO6JvPPsjMDV
         8AZP30CGw/GRAPGUCrh4hiurBcNWgNw9h0/shsG/NamS8dU5+Vnk+o3X/Y9/ijy+pb7q
         1A1DZMCeFWNUHIoWAdRHckuA0qneY9chFORhTyq5t3WF4prlGHbKaSzqGE/mgtIaUYZy
         WXDjnvBhzTOFyhyf+5wHtKvlezqIh5tChXBaZpmqyj167g8OL4KfYphNmvUOgeu6oUPx
         sUIIHNY4eLG+CDk0c1W8Xxf0SNxbcxP6ck5m4+d6An+xqlsYhYsXqX9tzFHCLTIgZjas
         x/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797553297; x=1798158097;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PbdYpqzFT12jmfkHAZRqmxhjFatPuikHsCUngkati4=;
        b=ASwnYrxec/7UgCme9WOTr/YqNrC3t++A6KtkC39AfeR8qr+Yz4Z0uyK8ma/upvUYQ8
         zG1sHT8W1eTpEsQUCnNty9Rvq5ux464TnKiJEplDqcZoU36WtjOjNJv+wc3+3Oxy+VR/
         3YhrkABvb4iKTZdMHadxSEdNl+5hDgWmK63H6T7lTsos/+sI+/DE93Y3UX9h8SkpfZ7Y
         5I2gMLH86n55x8bzmn1bdG2r72vAN7fLwTf4oxZdr+Vfkbdn4zBHJPMiA8VXY4NbBbzn
         8KGZzg0Aopm1N6ZyROo6AgkwKHglCN7RQW4y05iO/ZWZXn+nu1BKgMxo9mL+dGTbQqOS
         19tw==
X-Forwarded-Encrypted: i=1; AL+hErGaw3owJGSlBRivVxBm23PCxzmFF+v9hvGLR5dnbQt6SDfGv55+70sQ3vtEb8b6ptQKfjVnBePApQ==@kvack.org
X-Gm-Message-State: AB4q+uEZ9l/SGVJ1sc4Ax4O+hBg18WLvMQ/QkpbixZY4xMipUx8Xtt33
	mG+/uWf+ea0aVTDZIzUA6zIDO86vNo/Vzy5xbjfboKQpotw1P4t15XGAyQ/5cEYVSA==
X-Gm-Gg: AZFdTZeF0kMGTGRDjREtlpvjAfvyA/jvbwiJaVhuhMu1qtpTWRUzytHji5di7T6jQ0t
	TKsPbd7kSSb6HX/r6vcRQwwS6IbWJwPYm2rP/CEVyI6ngArEYu6UnmFWHYCYPJTEM0T7JDhIma5
	xrNeoCqlSPCABwNdf+MF7CuVAbmEaJl24q6Kt4eEvweevQjhFBNa8vy02kMQem8YjrrcbfUuzR9
	KACWEN0028TXHzRWLNPwsUMM8BcYPfoPmknxVvvQTL1co2vYC0cV8G4ZehqknmkATpNqDXi+tQ3
	mY89AbWiANPv5IP4e5h6WUH8blxV0d+FutR47o1gip9iRVwAVOesm7IgJOI6zp2RwctMWRUSRa2
	JVIuGF6MC/1ydl3tURBDa1ykSnwcryslrBu7wAkMg6MRoj+4Voybg8kU8Y65mbv6n4eOi9Gw9if
	TJXhzZG1nlRwEkk5mEAqeQAFIkFBZURWg5VD46IePNbTGkkob8Iq3D1kZAlL38po1cmRJcUC3gA
	2K/iTvV/iSGXZ05rTssyZVi4cTer7qVqnQadrzhY5j4i+NeXG3GD1WgTIYvPGKUwmF+uUbnxLXo
	hlsSsIN3sLhFsGGe5slRQOdf6U9fOfh3vCEHhkhPZOkSzQRLg1inxndonIKOPAz/Gf6GPHV8htf
	itAJYFRMpi5Mw
X-Received: by 2002:a17:903:38c5:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f56cffab20mr249065ad.21.1797553296242;
        Thu, 17 Dec 2026 16:21:36 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm853756a91.1.2026.12.17.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:21:35 -0800 (PST)
Date: Thu, 17 Dec 2026 16:21:30 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 01/20] scsi: stex: Don't use
 pci_dev.saved_config_space as a scratch buffer
Message-ID: <20261218001952.GA3725165.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-2-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-2-dmatlack@google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 005D8180006
X-Rspamd-Server: rspam03
X-Stat-Signature: umc3stxrxxhwuihxbyy4fi5mxj4fcc8x
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797553297-81651
X-HE-Meta: U2FsdGVkX1/j2D+rB2LMuJsy+MxS3JkrVxPmW2IKKT6cpZdjDD60TIeUYIUuTAH3l2EG47z1tv3z7WvPyDeQPJdHScT6/bnriUrfw+ns9p2ckmxt4lnWjauYBl6loGUmsaVPusBQ2EdCOWV0wKL56YwVf5xMBYlcRidvsB+nWx7Xc8in1lFF4yoLUbP6UPrHVPmwKC3pL3hzy45uDwAdH3UH0ygblffpb4JWsiyj4Vjsb9rP8WYEpkw0H0azekYBkP6EJ8dPkUX108tgWJtrNw4NS7KyUvHEde/+slasnqd0F81V/jpfpRBHN69I78QTK9KuBtsEsnOLecbcNcaBdRoy0BPEoHb1fDK4bTF3GxBkcWgvVvXm2caSGV6EN1H4EMKj6R9zzKE5ofbWPhi65heRprrZjXgGJKteoTo2ynran+LdDIZQqV/dj585kJIvKq9IINlRKKL4X8ym7vdjZAGhxlvlICH6Tey1AjnT3CN41s/aE+JnhZZigrMQoRlfjoXTP21MTM7NfYd9PYgNla1VLiw/XdBlJHwShEPQoK9eUG8WwqOreejz3uvPjHNlNIZcEyyeZWl0C1QIzrznbBBkmE2+OHc09M/oPND8OLY+X1o992zlG00pa6Lcb5e+Mi4y2rwm46OuTZNm9/T8ICjCEp2/M6lHr43QZNocVUQScRs0CkwZ2PSugBEajt22xPTu60N4ga7GdE96aKk6iv55frcWIUnGG2bhUmFfCBistW4TvJN5h5xtJTS7LejXjCyEY0xhGBqmcPyBFSAxyB4UYAUvSMkvYHopelOfsKaUoYNQxRVMzBs8UHGtioaGbY0Eo7sI67Qytac4+ofTMBJqTKMRttmTZfd+94Pd8PTWX7KuQEdM1mgn23W4Mdgs7XjDNA7HmQ/fYR9gUs4XqfV0SWK7aC6gWNBR+UCt5qSQrEI8NnNFLQvt1xKB0ouURv0VaA1LzUkQtDW5QJP
 71nK3kQX
 Sn7dXxHCpKBDabwq/XS7eQM+nR976pc1Gqa8IQKyL24xJBkjnc7d2kzmCY0HOU2wzHPO3xM9nsi5/6JTlgikOM06yUd2LpUn8GPxyaa5u1bttyTDpFUEHfUYO6zggdZGRihDNxVF87lKj2fmMFkhgWOXG70FZWbqvRnzzCg7d27o1/SCK8PdKl6p7rSKzrpSzQDUb3poQXGUZgZEiFMHhtWJqWsWQRBo7ztDaTb4mO81HFtDde6o7DFwmL8xHK4muFgr0EnIQP/muLxMaLr9G2IkMtdmoBnYvKkxLbwPpMdaBUqhKfaDA5V0LEWLHEU1Z4DpxTuuDBoVV9fGnmhCnqUSZ9vb7lCyG8UpdvmkurHlDrAVO5TjDh4A+2bnB0ZAzq7iGL94LT68wlXxsGs0oSBJs24D4dWBDu2U486sKlIxE3Scvjw5vovyJHPtb/La2oetXb975p67i/jdSOsZ/8nNvqwsxEhH9hyb6r/agprablUg8oN9plEVoGQ3/UEI4rwtdaNng2wCuzZ2xjLE6xIXivMeTRoIyYd6MN1SKln3FrwftxQpOEBjGqetE3cJYaJ5cpKeom7HgW/pnHkTU9bVqHdU+ojTcJ3VNjf+3GfHvVKRhF4LON3SA4ulwqdF1obTRFrEIzRjuHlrll8k3XurXGQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:53:47PM +0000, David Matlack wrote:
> Save the configuration space header in a local buffer around the
> secondary bus reset in stex_hard_reset(), instead of in
> pci_dev.saved_config_space.
> 
> saved_config_space holds the header that the PCI core saved with
> pci_save_state() and restores with pci_restore_state().
> stex_hard_reset() only needs somewhere to keep the header while the bus
> is reset, but borrowing saved_config_space overwrites the PCI core's
> saved copy and ties the driver to a field that the PCI core is about to
> replace.
> 
> The device sees the same configuration accesses as before.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/scsi/stex.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
> index d4899816f7dc..7f14eeab6d18 100644
> --- a/drivers/scsi/stex.c
> +++ b/drivers/scsi/stex.c
> @@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
>  
>  static void stex_hard_reset(struct st_hba *hba)
>  {
> +	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
>  	struct pci_bus *bus;
>  	int i;
>  	u16 pci_cmd;
>  	u8 pci_bctl;
>  
> -	for (i = 0; i < 16; i++)
> -		pci_read_config_dword(hba->pdev, i * 4,
> -			&hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
>  
>  	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
>  	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
> @@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
>  	}
>  
>  	ssleep(5);
> -	for (i = 0; i < 16; i++)
> -		pci_write_config_dword(hba->pdev, i * 4,
> -			hba->pdev->saved_config_space[i]);
> +	for (i = 0; i < ARRAY_SIZE(config); i++)
> +		pci_write_config_dword(hba->pdev, i * 4, config[i]);
>  }
>  
>  static int stex_yos_reset(struct st_hba *hba)

Reviewed-by: Vipin Sharma <vipinsh@google.com>


